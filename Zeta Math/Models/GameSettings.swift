import Foundation

struct GameSettings: Codable, Hashable {
    var operationSettings: [MathOperation: OperationSettings]
    var timerDuration: Int

    var selectedOperations: [MathOperation] {
        operationSettings.values.filter { $0.isEnabled }.map { $0.operation }
    }

    func hasValidSettings() -> Bool {
        return !selectedOperations.isEmpty &&
               operationSettings.values.allSatisfy { $0.isValid }
    }

    static func defaultSettings() -> GameSettings {
        var settings: [MathOperation: OperationSettings] = [:]
        for operation in MathOperation.allCases {
            settings[operation] = OperationSettings.defaultSettings(for: operation)
        }
        return GameSettings(
            operationSettings: settings,
            timerDuration: 60
        )
    }
}
