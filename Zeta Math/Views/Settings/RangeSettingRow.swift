import SwiftUI

struct RangeSettingRow: View {
    @Binding var settings: OperationSettings
    let onUpdate: (Int, Int) -> Void
    @State private var minText: String = ""
    @State private var maxText: String = ""
    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Min")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    TextField("Min", text: $minText)
                        .keyboardType(.numbersAndPunctuation)
                        .textFieldStyle(.roundedBorder)
                        .frame(width: 80)
                        .focused($isFocused)
                        .onChange(of: minText) { oldValue, newValue in
                            // Filter to only allow digits
                            let filtered = newValue.filter { $0.isNumber }
                            if filtered != newValue {
                                minText = filtered
                                return
                            }
                            if let min = Int(filtered), min > 0, min < settings.maxValue {
                                onUpdate(min, settings.maxValue)
                            }
                        }
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text("Max")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    TextField("Max", text: $maxText)
                        .keyboardType(.numbersAndPunctuation)
                        .textFieldStyle(.roundedBorder)
                        .frame(width: 80)
                        .focused($isFocused)
                        .onChange(of: maxText) { oldValue, newValue in
                            // Filter to only allow digits
                            let filtered = newValue.filter { $0.isNumber }
                            if filtered != newValue {
                                maxText = filtered
                                return
                            }
                            if let max = Int(filtered), max > settings.minValue {
                                onUpdate(settings.minValue, max)
                            }
                        }
                }
            }

            if settings.operation == .division {
                Toggle("Allow Decimals", isOn: Binding(
                    get: { settings.allowDecimals },
                    set: { _ in }
                ))
                .font(.caption)
            }
        }
        .padding(.leading, 16)
        .onAppear {
            minText = "\(settings.minValue)"
            maxText = "\(settings.maxValue)"
        }
        .onChange(of: settings.minValue) { oldValue, newValue in
            minText = "\(newValue)"
        }
        .onChange(of: settings.maxValue) { oldValue, newValue in
            maxText = "\(newValue)"
        }
    }
}
