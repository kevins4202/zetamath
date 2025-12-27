import SwiftUI

struct SettingsView: View {
    @StateObject private var viewModel = SettingsViewModel()
    @State private var navigationPath = NavigationPath()

    var body: some View {
        NavigationStack(path: $navigationPath) {
            ZStack(alignment: .bottom) {
                VStack(spacing: 0) {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 12) {
                            ForEach(MathOperation.allCases, id: \.self) { operation in
                                let settings = Binding(
                                    get: { viewModel.gameSettings.operationSettings[operation]! },
                                    set: { viewModel.gameSettings.operationSettings[operation] = $0 }
                                )

                                OperationToggleRow(
                                    operationSettings: settings,
                                    onToggle: { viewModel.toggleOperation(operation) },
                                    onRangeUpdate: { min, max in
                                        viewModel.updateRange(for: operation, min: min, max: max)
                                    }
                                )
                                Divider()
                            }

                            TimerSettingRow(
                                duration: $viewModel.gameSettings.timerDuration,
                                onUpdate: { viewModel.updateTimer(duration: $0) }
                            )

                            if let error = viewModel.validationError {
                                Text(error)
                                    .font(.caption)
                                    .foregroundStyle(.red)
                            }
                        }
                        .padding()
                        .padding(.bottom, 140) // Add padding for buttons
                    }
                    .scrollDismissesKeyboard(.interactively)
                }

                VStack(spacing: 12) {
                    Button(action: {
                        navigationPath.append(viewModel.gameSettings)
                    }) {
                        Text("Start Game")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(viewModel.gameSettings.hasValidSettings() ? Color.black : Color.gray)
                            .cornerRadius(12)
                    }
                    .disabled(!viewModel.gameSettings.hasValidSettings())

                    NavigationLink(destination: AnalyticsView()) {
                        Text("View Analytics")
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
                .background(Color(uiColor: .systemBackground))
            }
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(for: GameSettings.self) { settings in
                GameView(
                    gameSettings: settings,
                    onDismissToRoot: {
                        navigationPath.removeLast(navigationPath.count)
                    },
                    onPlayAgain: {
                        navigationPath.removeLast(navigationPath.count)
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            navigationPath.append(settings)
                        }
                    }
                )
            }
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Done") {
                        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                    }
                }
            }
        }
    }
}
