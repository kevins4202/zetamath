import Foundation

struct OperationSettings: Codable, Hashable {
    let operation: MathOperation
    var isEnabled: Bool
    var minValue: Int
    var maxValue: Int
    var allowNegativeResults: Bool
    var allowDecimals: Bool

    static func defaultSettings(for operation: MathOperation) -> OperationSettings {
        switch operation {
        case .addition:
            return OperationSettings(
                operation: .addition,
                isEnabled: true,
                minValue: 1,
                maxValue: 100,
                allowNegativeResults: false,
                allowDecimals: false
            )
        case .subtraction:
            return OperationSettings(
                operation: .subtraction,
                isEnabled: true,
                minValue: 1,
                maxValue: 100,
                allowNegativeResults: false,
                allowDecimals: false
            )
        case .multiplication:
            return OperationSettings(
                operation: .multiplication,
                isEnabled: true,
                minValue: 1,
                maxValue: 12,
                allowNegativeResults: false,
                allowDecimals: false
            )
        case .division:
            return OperationSettings(
                operation: .division,
                isEnabled: false,
                minValue: 1,
                maxValue: 12,
                allowNegativeResults: false,
                allowDecimals: false
            )
        }
    }

    var isValid: Bool {
        return minValue < maxValue
    }
}
