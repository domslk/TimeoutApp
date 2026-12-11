import Inject
import SwiftUI

struct UsernameView: View {
  @Environment(OnboardingAnswers.self) private var onboardingAnswers
  @ObserveInjection private var inject

  @State var username = ""
  @State private var isAvailable: Bool?

  var body: some View {
    VStack {
      QuestionScreen(
        title: "Set your username",
        subtitle: "How do you want to appear on Timeout?",
        onContinue: {
          onboardingAnswers.username = username
        },
        canContinue: !username.isEmpty,
        nextScreen: {
          SignUp()
        },
        content: {
          customTextField(
            label: "Enter your username here",
            placeholder: "johnstudy",
            prefix: "@",
            autoCorrect: false,
            autoCapital: false,
            type: .text,
            text: $username
          )
          .padding(.horizontal, 16)
        }
      )
      .padding(.bottom, 16)
    }
    .enableInjection()
  }
}
