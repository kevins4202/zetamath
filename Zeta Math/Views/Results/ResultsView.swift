import SwiftUI

struct ResultsView: View {
    let gameResult: GameResult
    let gameSettings: GameSettings
    let onChangeSettings: () -> Void
    let onPlayAgain: (() -> Void)?
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 40) {
            Spacer()

            VStack(spacing: 8) {
                Text("\(gameResult.correctAnswers)")
                    .font(.system(size: 96, weight: .bold))
                Text("questions")
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }

            Text(TimeFormatter.formatTimeInterval(gameResult.averageTimePerQuestion))
                .font(.system(size: 48, weight: .semibold))
            Text("avg time per question")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Spacer()

            VStack(spacing: 12) {
                Button(action: {
                    if let onPlayAgain = onPlayAgain {
                        onPlayAgain()
                    }
                }) {
                    Text("Play Again")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.black)
                        .cornerRadius(12)
                }

                NavigationLink(destination: AnalyticsView()) {
                    Text("View Analytics")
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.primary.opacity(0.1))
                        .cornerRadius(12)
                }

                Button(action: {
                    onChangeSettings()
                }) {
                    Text("Change Settings")
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.primary.opacity(0.1))
                        .cornerRadius(12)
                }
            }
            .padding(.horizontal)
            .padding(.bottom)
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            AnalyticsManager.shared.saveGameResult(gameResult, settings: gameSettings)
        }
    }
}
