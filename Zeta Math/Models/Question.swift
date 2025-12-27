import Foundation

struct Question: Identifiable, Equatable {
    let id = UUID()
    let operation: MathOperation
    let operandA: Int
    let operandB: Int
    let correctAnswer: Double
    var userAnswer: Double?
    var timeToAnswer: TimeInterval?

    var isCorrect: Bool {
        guard let userAnswer = userAnswer else { return false }

        if operation == .division && operandB != 0 {
            return abs(userAnswer - correctAnswer) < 0.01
        } else {
            return Int(userAnswer) == Int(correctAnswer)
        }
    }

    var questionText: String {
        return "\(operandA) \(operation.symbol) \(operandB)"
    }
}
