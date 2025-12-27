import SwiftUI

enum AnalyticsFilterType {
    case timePeriod
    case timerDuration
}

struct AnalyticsView: View {
    @State private var filterType: AnalyticsFilterType = .timePeriod
    @State private var selectedTimeFilter: TimeFilter = .week
    @State private var selectedTimerDuration: Int?
    @State private var availableTimerDurations: [Int] = []
    @State private var showingHistory = false

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Analytics")
                    .font(.title2)
                    .fontWeight(.bold)

                Spacer()

                Button(action: {
                    showingHistory = true
                }) {
                    Image(systemName: "list.bullet")
                        .font(.title3)
                }
            }
            .padding(.horizontal)
            .padding(.top)

            // Filter type toggle
            Picker("Filter Type", selection: $filterType) {
                Text("Overall").tag(AnalyticsFilterType.timePeriod)
                Text("By Timer").tag(AnalyticsFilterType.timerDuration)
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)

            // Filter buttons
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    if filterType == .timePeriod {
                        ForEach(TimeFilter.allCases, id: \.self) { filter in
                            Button(action: {
                                selectedTimeFilter = filter
                            }) {
                                Text(filter.rawValue)
                                    .font(.caption)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(selectedTimeFilter == filter ? Color.blue : Color.gray.opacity(0.2))
                                    .foregroundStyle(selectedTimeFilter == filter ? .white : .primary)
                                    .cornerRadius(8)
                            }
                        }
                    } else {
                        ForEach(availableTimerDurations, id: \.self) { duration in
                            Button(action: {
                                selectedTimerDuration = duration
                            }) {
                                Text(TimeFormatter.formatTimerOption(duration))
                                    .font(.caption)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(selectedTimerDuration == duration ? Color.blue : Color.gray.opacity(0.2))
                                    .foregroundStyle(selectedTimerDuration == duration ? .white : .primary)
                                    .cornerRadius(8)
                            }
                        }
                    }
                }
                .padding(.horizontal)
            }

            ScrollView {
                VStack(spacing: 12) {
                    if filterType == .timePeriod {
                        OverallStatsView(timeFilter: selectedTimeFilter)
                    } else if let duration = selectedTimerDuration {
                        TimerStatsView(timerDuration: duration)
                    } else {
                        Text("No games played with this timer duration")
                            .foregroundStyle(.secondary)
                            .padding()
                    }
                }
                .padding(.horizontal)
            }

            Spacer()
        }
        .onAppear {
            loadAvailableTimers()
        }
        .onChange(of: filterType) { _, _ in
            loadAvailableTimers()
        }
        .sheet(isPresented: $showingHistory) {
            GameHistoryView(timeFilter: selectedTimeFilter)
        }
    }

    private func loadAvailableTimers() {
        let userId = AnalyticsManager.shared.currentUserId
        availableTimerDurations = AnalyticsManager.shared.getAvailableTimerDurations(for: userId)
        if !availableTimerDurations.isEmpty && selectedTimerDuration == nil {
            selectedTimerDuration = availableTimerDurations.first
        }
    }
}

struct OverallStatsView: View {
    let timeFilter: TimeFilter
    @State private var stats: OverallStats

    init(timeFilter: TimeFilter = .week) {
        self.timeFilter = timeFilter
        let userId = AnalyticsManager.shared.currentUserId
        _stats = State(initialValue: AnalyticsManager.shared.getOverallStats(for: userId, timeFilter: timeFilter))
    }

    var body: some View {
        Group {
            StatRow(
                icon: "gamecontroller.fill",
                label: "Total Games",
                value: "\(stats.totalGames)"
            )

            StatRow(
                icon: "number",
                label: "Total Questions",
                value: "\(stats.totalQuestionsAnswered)"
            )

            StatRow(
                icon: "hare.fill",
                label: "Fastest Avg Time",
                value: TimeFormatter.formatTimeInterval(stats.fastestAvgTime)
            )

            StatRow(
                icon: "clock.fill",
                label: "Overall Avg Time",
                value: TimeFormatter.formatTimeInterval(stats.overallAvgTime)
            )
        }
        .onChange(of: timeFilter) { _, newValue in
            let userId = AnalyticsManager.shared.currentUserId
            stats = AnalyticsManager.shared.getOverallStats(for: userId, timeFilter: newValue)
        }
    }
}

struct TimerStatsView: View {
    let timerDuration: Int
    @State private var stats: TimerStats

    init(timerDuration: Int) {
        self.timerDuration = timerDuration
        let userId = AnalyticsManager.shared.currentUserId
        _stats = State(initialValue: AnalyticsManager.shared.getTimerStats(for: userId, timerDuration: timerDuration))
    }

    var body: some View {
        Group {
            StatRow(
                icon: "gamecontroller.fill",
                label: "Total Games",
                value: "\(stats.totalGames)"
            )

            StatRow(
                icon: "star.fill",
                label: "Best Game",
                value: "\(stats.bestGame)"
            )

            StatRow(
                icon: "chart.bar.fill",
                label: "Avg Questions/Game",
                value: String(format: "%.1f", stats.averageQuestionsPerGame)
            )

            StatRow(
                icon: "clock.fill",
                label: "Avg Time/Question",
                value: TimeFormatter.formatTimeInterval(stats.averageTimePerQuestion)
            )
        }
        .onChange(of: timerDuration) { _, newValue in
            let userId = AnalyticsManager.shared.currentUserId
            stats = AnalyticsManager.shared.getTimerStats(for: userId, timerDuration: newValue)
        }
    }
}
