import SwiftUI

struct TimerSettingRow: View {
    @Binding var duration: Int
    let onUpdate: (Int) -> Void

    let timerOptions = [15, 30, 60, 120, 300]

    var body: some View {
        HStack {
            Text("Time Limit")
                .font(.body)

            Spacer()

            Picker("Time Limit", selection: Binding(
                get: { duration },
                set: { newValue in onUpdate(newValue) }
            )) {
                ForEach(timerOptions, id: \.self) { seconds in
                    Text(TimeFormatter.formatTimerOption(seconds))
                        .tag(seconds)
                }
            }
            .pickerStyle(.menu)
        }
    }
}
