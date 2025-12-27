import SwiftUI

struct StatRow: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(.black)
                .frame(width: 30)

            Text(label)
                .font(.body)

            Spacer()

            Text(value)
                .font(.body)
                .fontWeight(.bold)
                .monospacedDigit()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
        )
    }
}
