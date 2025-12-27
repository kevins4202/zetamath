import Foundation
import SwiftUI

class SettingsViewModel: ObservableObject {
    @Published var gameSettings: GameSettings
    @Published var validationError: String?

    private let userDefaultsKey = "com.zetamath.gamesettings"

    init() {
        if let data = UserDefaults.standard.data(forKey: userDefaultsKey),
           let decoded = try? JSONDecoder().decode(GameSettings.self, from: data) {
            self.gameSettings = decoded
        } else {
            self.gameSettings = GameSettings.defaultSettings()
        }
    }

    func toggleOperation(_ operation: MathOperation) {
        gameSettings.operationSettings[operation]?.isEnabled.toggle()
        saveSettings()
    }

    func updateRange(for operation: MathOperation, min: Int, max: Int) {
        gameSettings.operationSettings[operation]?.minValue = min
        gameSettings.operationSettings[operation]?.maxValue = max
        saveSettings()
    }

    func updateTimer(duration: Int) {
        gameSettings.timerDuration = duration
        saveSettings()
    }

    func validateSettings() -> Bool {
        validationError = nil

        if gameSettings.selectedOperations.isEmpty {
            validationError = "Please select at least one operation"
            return false
        }

        for settings in gameSettings.operationSettings.values where settings.isEnabled {
            if !settings.isValid {
                validationError = "Invalid range for \(settings.operation.displayName)"
                return false
            }
        }

        return true
    }

    func resetToDefaults() {
        gameSettings = GameSettings.defaultSettings()
        saveSettings()
    }

    private func saveSettings() {
        if let encoded = try? JSONEncoder().encode(gameSettings) {
            UserDefaults.standard.set(encoded, forKey: userDefaultsKey)
        }
    }
}
