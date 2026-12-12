import SwiftUI
import Inject
import Supabase


struct VerifyEmailView: View {
    @ObserveInjection var inject
    @AppStorage("completedOnboarding") private var completedOnboarding = false
    @Environment(OnboardingAnswers.self) private var onboardingAnswers
    @Environment(UserData.self) private var userData
    let email: String
        
    @State private var code = ""
    @State private var isLoading = false
    @State private var errorText: String?


    var body: some View {
        


        VStack (spacing: 16){
            Text("Check your inbox")
                .font(.custom("BricolageGrotesque-Bold", size: 28))
            Text("We sent a code to \(email)")
                .font(.custom("BricolageGrotesque-Regular", size: 16))
                .foregroundStyle(Color(hex: 0x9c9c9c))
                .padding(.bottom, 20)

            CodeField(code: $code)
            if let errorText {
                Text(errorText)
                    .font(.custom("BricolageGrotesque-Regular", size: 13))
                    .foregroundStyle(.red)
            }

            Spacer()

            BigButton(text: isLoading ? "One second..." : "Verify", canContinue: code.count >= 6 && !isLoading) {
                verify()
            }
            .padding(.bottom, 16)
        }
        .enableInjection()
        .padding(.horizontal, 16)
        .padding(.top, 40)
    }



    func verify() {
        Task {
            isLoading = true
            defer { isLoading = false }
            errorText = nil

            do {
                try await supabase.auth.verifyOTP(email: email, token: code, type: .signup)
                try await onboardingAnswers.save()
                userData.name = onboardingAnswers.name
                userData.username = onboardingAnswers.username
                completedOnboarding = true

            } catch {
                errorText = error.localizedDescription
            }
        }
    }
}