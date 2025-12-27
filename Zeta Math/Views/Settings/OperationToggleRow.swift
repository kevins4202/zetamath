import SwiftUI

struct OperationToggleRow: View {
    @Binding var operationSettings: OperationSettings
    let onToggle: () -> Void
    let onRangeUpdate: (Int, Int) -> Void
    @State private var isExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Toggle(isOn: Binding(
                    get: { operationSettings.isEnabled },
                    set: { _ in onToggle() }
                )) {
                    HStack(spacing: 12) {
                        Text(operationSettings.operation.symbol)
                            .font(.title2)
                            .frame(width: 30)
                        Text(operationSettings.operation.displayName)
                            .font(.body)
                    }
                }

                if operationSettings.isEnabled {
                    Button(action: {
                        isExpanded.toggle()
                    }) {
                        Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                            .foregroundStyle(.primary)
                    }
                }
            }

            if operationSettings.isEnabled && isExpanded {
                RangeSettingRow(settings: $operationSettings, onUpdate: onRangeUpdate)
            }
        }
        .padding(.vertical, 4)
    }
}
