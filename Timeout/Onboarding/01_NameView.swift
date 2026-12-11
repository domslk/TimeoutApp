import Inject
import SwiftUI

struct NameView: View {
  @Environment(OnboardingAnswers.self) private var onboardingAnswers
  @ObserveInjection private var inject

  @State var name = ""

  var body: some View {
    VStack {
      QuestionScreen(
        title: "What's your name?",
        subtitle: "Let's get to know eachother more",
        onContinue: {
          onboardingAnswers.name = name
        },
        canContinue: !name.isEmpty,
        nextScreen: {
          phoneTimePerDay()
        },
        content: {
          customTextField(
            label: "Enter your name here",
            placeholder: "John",
            autoCorrect: false,
            type: .text,
            text: $name
          )
          .padding(.horizontal, 16)
        }
      )
      .padding(.bottom, 16)
    }
    .enableInjection()
  }
}
