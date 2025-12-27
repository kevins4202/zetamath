import Foundation

struct GameResult {
    let questions: [Question]
    let totalTime: TimeInterval

    var totalQuestions: Int {
        questions.count
    }

    var correctAnswers: Int {
        questions.filter { $0.isCorrect }.count
    }

    var accuracy: Double {
        guard totalQuestions > 0 else { return 0.0 }
        return Double(correctAnswers) / Double(totalQuestions) * 100.0
    }

    var averageTimePerQuestion: TimeInterval {
        guard totalQuestions > 0 else { return 0.0 }
        let totalAnswerTime = questions.compactMap { $0.timeToAnswer }.reduce(0, +)
        return totalAnswerTime / Double(totalQuestions)
    }

    var score: String {
        "\(correctAnswers)/\(totalQuestions)"
    }
}
