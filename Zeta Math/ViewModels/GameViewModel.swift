import Foundation
import SwiftUI
import Combine
import UIKit

enum GameState {
    case notStarted
    case playing
    case finished
}

class GameViewModel: ObservableObject {
    @Published var currentQuestion: Question?
    @Published var answeredQuestions: [Question] = []
    @Published var timeRemaining: Int
    @Published var gameState: GameState = .notStarted
    @Published var userInput: String = ""

    var correctAnswerCount: Int {
        answeredQuestions.filter { $0.isCorrect }.count
    }

    let gameSettings: GameSettings
    private var timer: AnyCancellable?
    private var questionStartTime: Date?
    private let startTime: Date
    private let hapticGenerator = UINotificationFeedbackGenerator()

    init(gameSettings: GameSettings) {
        self.gameSettings = gameSettings
        self.timeRemaining = gameSettings.timerDuration
        self.startTime = Date()
        hapticGenerator.prepare()
    }

    func startGame() {
        gameState = .playing
        timeRemaining = gameSettings.timerDuration
        answeredQuestions = []
        generateNextQuestion()
        startTimer()
    }

    func checkAndSubmitAnswer() {
        guard var question = currentQuestion,
              !userInput.isEmpty,
              let userAnswer = Double(userInput) else {
            return
        }

        question.userAnswer = userAnswer

        // Check if answer is correct
        let isCorrect: Bool
        if question.operation == .division && question.operandB != 0 {
            isCorrect = abs(userAnswer - question.correctAnswer) < 0.01
        } else {
            isCorrect = Int(userAnswer) == Int(question.correctAnswer)
        }

        // Only proceed if correct
        if isCorrect {
            // Haptic feedback for correct answer
            hapticGenerator.notificationOccurred(.success)
            hapticGenerator.prepare() // Prepare for next use

            if let startTime = questionStartTime {
                question.timeToAnswer = Date().timeIntervalSince(startTime)
            }
            answeredQuestions.append(question)
            userInput = ""
            generateNextQuestion()
        }
    }

    func generateNextQuestion() {
        let enabledOperations = gameSettings.selectedOperations
        guard !enabledOperations.isEmpty else { return }

        let randomOperation = enabledOperations.randomElement()!
        guard let settings = gameSettings.operationSettings[randomOperation] else { return }

        currentQuestion = QuestionGenerator.generateQuestion(for: randomOperation, settings: settings)
        questionStartTime = Date()
    }

    func endGame() -> GameResult {
        stopTimer()
        gameState = .finished

        let totalTime = Date().timeIntervalSince(startTime)
        return GameResult(questions: answeredQuestions, totalTime: totalTime)
    }

    func resetGame() {
        stopTimer()
        gameState = .notStarted
        currentQuestion = nil
        answeredQuestions = []
        userInput = ""
        timeRemaining = gameSettings.timerDuration
    }

    private func startTimer() {
        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.timerTick()
            }
    }

    private func stopTimer() {
        timer?.cancel()
        timer = nil
    }

    private func timerTick() {
        if timeRemaining > 0 {
            timeRemaining -= 1
        } else if gameState == .playing {
            stopTimer()
            DispatchQueue.main.async { [weak self] in
                guard let self = self else { return }
                let _ = self.endGame()
            }
        }
    }
}
