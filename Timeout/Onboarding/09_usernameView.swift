import Inject
import SwiftUI
import Supabase 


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
        canContinue: !username.isEmpty,
        doBeforeContinuing: {
          do {
            isAvailable = try await supabase.rpc("check_username_availability", params: ["p_username": username])
          .execute()
          .value
          if isAvailable == true {
            onboardingAnswers.username = username
          }
          return isAvailable ?? false
          } catch {
            print("Username check failed: ", error)
            return false
          }
        },
        nextScreen: {
          SignUp()
        },
        content: {
          if isAvailable == false {
            Text("This username is not available")
              .foregroundStyle(.red)
          }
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
      .onChange(of: username) {
        isAvailable = nil
      }
    }
    .enableInjection()
  }
}
