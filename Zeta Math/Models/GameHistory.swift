import Foundation

struct GameHistory: Codable, Identifiable {
    let id: UUID
    let userId: String
    let date: Date
    let questionsAnswered: Int
    let averageTimePerQuestion: TimeInterval
    let timerDuration: Int
    let operationsUsed: [String]

    init(from result: GameResult, settings: GameSettings, userId: String) {
        self.id = UUID()
        self.userId = userId
        self.date = Date()
        self.questionsAnswered = result.correctAnswers
        self.averageTimePerQuestion = result.averageTimePerQuestion
        self.timerDuration = settings.timerDuration
        self.operationsUsed = settings.selectedOperations.map { $0.rawValue }
    }
}
