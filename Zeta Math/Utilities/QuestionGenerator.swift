import Foundation

struct QuestionGenerator {
    static func generateQuestion(for operation: MathOperation, settings: OperationSettings) -> Question {
        let a: Int
        let b: Int
        let answer: Double

        switch operation {
        case .addition:
            a = Int.random(in: settings.minValue...settings.maxValue)
            b = Int.random(in: settings.minValue...settings.maxValue)
            answer = operation.calculate(a, b)

        case .subtraction:
            a = Int.random(in: settings.minValue...settings.maxValue)
            if settings.allowNegativeResults {
                b = Int.random(in: settings.minValue...settings.maxValue)
            } else {
                b = Int.random(in: settings.minValue...a)
            }
            answer = operation.calculate(a, b)

        case .multiplication:
            a = Int.random(in: settings.minValue...settings.maxValue)
            b = Int.random(in: settings.minValue...settings.maxValue)
            answer = operation.calculate(a, b)

        case .division:
            if settings.allowDecimals {
                a = Int.random(in: settings.minValue...settings.maxValue)
                b = Int.random(in: max(1, settings.minValue)...settings.maxValue)
            } else {
                b = Int.random(in: max(1, settings.minValue)...settings.maxValue)
                let multiplier = Int.random(in: settings.minValue...settings.maxValue)
                a = b * multiplier
            }
            answer = operation.calculate(a, b)
        }

        return Question(
            operation: operation,
            operandA: a,
            operandB: b,
            correctAnswer: answer
        )
    }
}
