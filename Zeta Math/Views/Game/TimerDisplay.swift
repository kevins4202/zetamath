import SwiftUI

struct TimerDisplay: View {
    let timeRemaining: Int
    let totalTime: Int

    var body: some View {
        Text(TimeFormatter.formatSeconds(timeRemaining))
            .font(.title3)
            .monospacedDigit()
    }
}
