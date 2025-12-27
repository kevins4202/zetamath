import SwiftUI

struct AnswerInputView: View {
    @Binding var userInput: String
    @FocusState.Binding var isFocused: Bool

    var body: some View {
        TextField("", text: $userInput)
            .font(.system(size: 36, weight: .semibold))
            .multilineTextAlignment(.center)
            .keyboardType(.numberPad)
            .focused($isFocused)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.black, lineWidth: 2)
            )
            .padding(.horizontal)
    }
}
