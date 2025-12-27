import SwiftUI

struct QuestionDisplay: View {
    let question: Question

    var body: some View {
        Text(question.questionText)
            .font(.system(size: 60, weight: .bold))
            .monospacedDigit()
    }
}
