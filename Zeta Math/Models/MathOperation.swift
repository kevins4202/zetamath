import Foundation

enum MathOperation: String, CaseIterable, Codable {
    case addition
    case subtraction
    case multiplication
    case division

    var symbol: String {
        switch self {
        case .addition:
            return "+"
        case .subtraction:
            return "−"
        case .multiplication:
            return "×"
        case .division:
            return "÷"
        }
    }

    var displayName: String {
        switch self {
        case .addition:
            return "Addition"
        case .subtraction:
            return "Subtraction"
        case .multiplication:
            return "Multiplication"
        case .division:
            return "Division"
        }
    }

    func calculate(_ a: Int, _ b: Int) -> Double {
        switch self {
        case .addition:
            return Double(a + b)
        case .subtraction:
            return Double(a - b)
        case .multiplication:
            return Double(a * b)
        case .division:
            return b != 0 ? Double(a) / Double(b) : 0
        }
    }
}
