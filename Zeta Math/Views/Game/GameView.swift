import SwiftUI

struct GameView: View {
    let gameSettings: GameSettings
    let onDismissToRoot: (() -> Void)?
    let onPlayAgain: (() -> Void)?
    @StateObject private var viewModel: GameViewModel
    @Environment(\.dismiss) var dismiss
    @FocusState private var answerFieldIsFocused: Bool
    @State private var showingResults = false
    @State private var gameResult: GameResult?

    init(gameSettings: GameSettings, onDismissToRoot: (() -> Void)? = nil, onPlayAgain: (() -> Void)? = nil) {
        self.gameSettings = gameSettings
        self.onDismissToRoot = onDismissToRoot
        self.onPlayAgain = onPlayAgain
        _viewModel = StateObject(wrappedValue: GameViewModel(gameSettings: gameSettings))
    }

    var body: some View {
        VStack(spacing: 40) {
            HStack {
                Spacer()

                TimerDisplay(timeRemaining: viewModel.timeRemaining, totalTime: gameSettings.timerDuration)

                Spacer()
            }
            .padding(.horizontal)
            .padding(.top)

            Spacer()

            if let question = viewModel.currentQuestion {
                QuestionDisplay(question: question)
            }

            Spacer()

            AnswerInputView(
                userInput: $viewModel.userInput,
                isFocused: $answerFieldIsFocused
            )
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(viewModel.gameState == .playing)
        .task {
            viewModel.startGame()
            // Small delay to ensure view is rendered before focusing
            try? await Task.sleep(nanoseconds: 100_000_000) // 0.1 seconds
            answerFieldIsFocused = true
        }
        .onDisappear {
            if viewModel.gameState == .playing {
                let _ = viewModel.endGame()
            }
        }
        .onChange(of: viewModel.userInput) { oldValue, newValue in
            viewModel.checkAndSubmitAnswer()
        }
        .onChange(of: viewModel.currentQuestion) { oldValue, newValue in
            // Refocus after each question (defer to next frame to avoid multiple updates)
            if newValue != nil {
                Task { @MainActor in
                    answerFieldIsFocused = true
                }
            }
        }
        .onChange(of: viewModel.gameState) { oldValue, newValue in
            if newValue == .finished {
                gameResult = viewModel.endGame()
                showingResults = true
            }
        }
        .navigationDestination(isPresented: $showingResults) {
            if let result = gameResult {
                ResultsView(
                    gameResult: result,
                    gameSettings: gameSettings,
                    onChangeSettings: {
                        // Reset game state and dismiss to root
                        viewModel.resetGame()
                        showingResults = false
                        gameResult = nil
                        if let onDismissToRoot = onDismissToRoot {
                            onDismissToRoot()
                        } else {
                            dismiss()
                        }
                    },
                    onPlayAgain: onPlayAgain
                )
            }
        }
    }
}
