import SwiftUI
import Inject
import Lottie
import AuthenticationServices
import GoogleSignIn

struct SignUp: View {
    @ObserveInjection var inject
    @State private var showEmailScreen = false

    // ============ email signup stuff =============
    @State private var email = ""
    @State private var password = ""
    @State private var repeatPassword = ""
    // =============================================

    @AppStorage("completedOnboarding") private var completedOnboarding = false
    @Environment(OnboardingAnswers.self) private var onboardingAnswers
    @Environment(UserData.self) private var userData
    @State private var socialError: String?



    var body: some View {
        VStack(spacing: 10) {
            Text("Timeout")
                .font(.custom("BricolageGrotesque-Bold", size: 24))
                .padding(.bottom, 100)
                .padding(.top, 20)
                
            Text("Earn your\nscroll.")
                .font(.custom("BricolageGrotesque-Bold", size:50))
                .multilineTextAlignment(.center)


            Text("Review your flashcards\nto unlock scrolling.")
                .multilineTextAlignment(.center)
                .font(.custom("BricolageGrotesque-Regular", size: 16))
                .foregroundStyle(.gray)
                .padding(.bottom, 50)


            VStack(spacing: 10) {
                signInWithAppleButton(action: {
                    socialSignIn { try await socialAuth.shared.signInWithApple() }
                })
                .padding(.horizontal, 16)
                signInWithGoogleButton(action: {
                    socialSignIn {
                        try await socialAuth.shared.signInWithGoogle()
                    }
                })
                .padding(.horizontal, 16)
                
                if let socialError {
                    Text(socialError)
                        .font(.custom("BricolageGrotesque-Regular", size: 13))
                        .foregroundStyle(.red)
                        .padding(.horizontal, 16)
                }

                OrDivider()
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)
                    .padding(.top, 16)


                signInWithEmailButton(action: {
                    showEmailScreen = true
                })
                    .padding(.horizontal, 16)

            }
            
            
            Spacer()

            Text("By continuing, you agree to our Privacy Policy and Terms and Conditions.")
                .font(.custom("BricolageGrotesque-Regular", size: 12))
                .multilineTextAlignment(.center)
                .foregroundStyle(Color(hex: 0x8a8a8a))
                .padding(.bottom, 18)
        }
        .navigationDestination(isPresented: $showEmailScreen, destination: { SignUpWithEmail() })
        .navigationBarBackButtonHidden(true)
        .enableInjection()
    }

    func socialSignIn(action: @escaping () async throws -> Void){
        Task {
            socialError = nil

            do {
                try await action()
                try await onboardingAnswers.save()
                userData.name = onboardingAnswers.name
                userData.username = onboardingAnswers.username
                completedOnboarding = true
            } catch {
                if (error as? ASAuthorizationError)?.code == .canceled { return }
                if (error as? GIDSignInError)?.code == .canceled { return }

                socialError = error.localizedDescription
            }
        }
    }
}