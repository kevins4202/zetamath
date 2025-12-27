import SwiftUI

struct GameHistoryView: View {
    let timeFilter: TimeFilter
    @Environment(\.dismiss) var dismiss
    @State private var games: [GameHistory] = []

    init(timeFilter: TimeFilter = .week) {
        self.timeFilter = timeFilter
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(games) { game in
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("\(game.questionsAnswered) questions")
                                .font(.headline)
                            Spacer()
                            Text(game.date, style: .date)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        HStack {
                            Text("Avg: \(TimeFormatter.formatTimeInterval(game.averageTimePerQuestion))")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                            Spacer()

                            Text(TimeFormatter.formatTimerOption(game.timerDuration))
                                .font(.caption)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.primary.opacity(0.1))
                                .cornerRadius(6)
                        }
                    }
                    .padding(.vertical, 4)
                }
                .onDelete(perform: deleteGames)
            }
            .navigationTitle("Game History")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
            .onAppear {
                loadGames()
            }
        }
    }

    private func loadGames() {
        let userId = AnalyticsManager.shared.currentUserId
        games = AnalyticsManager.shared.getFilteredHistory(userId: userId, timeFilter: timeFilter)
            .sorted { $0.date > $1.date } // Most recent first
    }

    private func deleteGames(at offsets: IndexSet) {
        for index in offsets {
            let game = games[index]
            AnalyticsManager.shared.deleteGame(game.id)
        }
        games.remove(atOffsets: offsets)
    }
}
