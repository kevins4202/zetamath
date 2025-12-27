import Foundation

enum TimeFilter: String, CaseIterable {
    case today = "Today"
    case week = "This Week"
    case month = "This Month"
    case allTime = "All Time"

    var dateRange: DateInterval? {
        let calendar = Calendar.current
        let now = Date()

        switch self {
        case .today:
            let start = calendar.startOfDay(for: now)
            return DateInterval(start: start, end: now)
        case .week:
            guard let start = calendar.date(byAdding: .day, value: -7, to: now) else { return nil }
            return DateInterval(start: start, end: now)
        case .month:
            guard let start = calendar.date(byAdding: .month, value: -1, to: now) else { return nil }
            return DateInterval(start: start, end: now)
        case .allTime:
            return nil
        }
    }
}

class AnalyticsManager {
    static let shared = AnalyticsManager()
    private let userDefaultsKey = "com.zetamath.gamehistory.v2"
    private let currentUserKey = "com.zetamath.currentuser"

    private init() {}

    var currentUserId: String {
        get {
            if let userId = UserDefaults.standard.string(forKey: currentUserKey) {
                return userId
            } else {
                let newId = UUID().uuidString
                UserDefaults.standard.set(newId, forKey: currentUserKey)
                return newId
            }
        }
        set {
            UserDefaults.standard.set(newValue, forKey: currentUserKey)
        }
    }

    func saveGameResult(_ result: GameResult, settings: GameSettings) {
        let history = GameHistory(from: result, settings: settings, userId: currentUserId)
        var allHistory = loadAllHistory()
        allHistory.append(history)

        if let encoded = try? JSONEncoder().encode(allHistory) {
            UserDefaults.standard.set(encoded, forKey: userDefaultsKey)
        }
    }

    func loadAllHistory() -> [GameHistory] {
        guard let data = UserDefaults.standard.data(forKey: userDefaultsKey),
              let decoded = try? JSONDecoder().decode([GameHistory].self, from: data) else {
            return []
        }
        return decoded
    }

    func getFilteredHistory(userId: String, timeFilter: TimeFilter) -> [GameHistory] {
        let allHistory = loadAllHistory()
        let userHistory = allHistory.filter { $0.userId == userId }

        if let dateRange = timeFilter.dateRange {
            return userHistory.filter { dateRange.contains($0.date) }
        }

        return userHistory
    }

    func deleteGame(_ gameId: UUID) {
        var allHistory = loadAllHistory()
        allHistory.removeAll { $0.id == gameId }

        if let encoded = try? JSONEncoder().encode(allHistory) {
            UserDefaults.standard.set(encoded, forKey: userDefaultsKey)
        }
    }

    func getOverallStats(for userId: String, timeFilter: TimeFilter) -> OverallStats {
        let history = getFilteredHistory(userId: userId, timeFilter: timeFilter)

        guard !history.isEmpty else {
            return OverallStats(
                totalGames: 0,
                totalQuestionsAnswered: 0,
                fastestAvgTime: 0,
                overallAvgTime: 0
            )
        }

        let totalGames = history.count
        let totalQuestions = history.map { $0.questionsAnswered }.reduce(0, +)
        let fastestAvgTime = history.map { $0.averageTimePerQuestion }.min() ?? 0
        let overallAvgTime = history.map { $0.averageTimePerQuestion }.reduce(0, +) / Double(totalGames)

        return OverallStats(
            totalGames: totalGames,
            totalQuestionsAnswered: totalQuestions,
            fastestAvgTime: fastestAvgTime,
            overallAvgTime: overallAvgTime
        )
    }

    func getTimerStats(for userId: String, timerDuration: Int) -> TimerStats {
        let allHistory = loadAllHistory()
        let history = allHistory.filter { $0.userId == userId && $0.timerDuration == timerDuration }

        guard !history.isEmpty else {
            return TimerStats(
                totalGames: 0,
                averageQuestionsPerGame: 0,
                bestGame: 0,
                averageTimePerQuestion: 0
            )
        }

        let totalGames = history.count
        let totalQuestions = history.map { $0.questionsAnswered }.reduce(0, +)
        let averageQuestionsPerGame = Double(totalQuestions) / Double(totalGames)
        let bestGame = history.map { $0.questionsAnswered }.max() ?? 0
        let averageTime = history.map { $0.averageTimePerQuestion }.reduce(0, +) / Double(totalGames)

        return TimerStats(
            totalGames: totalGames,
            averageQuestionsPerGame: averageQuestionsPerGame,
            bestGame: bestGame,
            averageTimePerQuestion: averageTime
        )
    }

    func getAvailableTimerDurations(for userId: String) -> [Int] {
        let allHistory = loadAllHistory()
        let userHistory = allHistory.filter { $0.userId == userId }
        let durations = Set(userHistory.map { $0.timerDuration })
        return Array(durations).sorted()
    }

    func clearHistory() {
        UserDefaults.standard.removeObject(forKey: userDefaultsKey)
    }
}

struct OverallStats {
    let totalGames: Int
    let totalQuestionsAnswered: Int
    let fastestAvgTime: TimeInterval
    let overallAvgTime: TimeInterval
}

struct TimerStats {
    let totalGames: Int
    let averageQuestionsPerGame: Double
    let bestGame: Int
    let averageTimePerQuestion: TimeInterval
}
