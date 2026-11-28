import SwiftUI
import Supabase
import Inject

struct SignInWithEmail: View {
    @ObserveInjection var inject
    @AppStorage("completedOnboarding") private var completedOnboarding = false

    @State private var email = ""
    @State private var password = ""
    @State private var isLoading = false
    @State private var signInError: String?

    var body: some View {
        let canContinue = !email.isEmpty && !password.isEmpty

        ScrollView {
            VStack {
                VStack(spacing: 10) {
                    Text("Welcome back")
                        .font(.custom("BricolageGrotesque-Bold", size: 28))
                    Text("Log in and get back to studying.")
                        .font(.custom("BricolageGrotesque-Light", size: 16))
                        .foregroundStyle(Color(hex: 0x9c9c9c))
                }
                .padding(.vertical, 40)

                customTextField(label: "Email", placeholder: "imstudying@usetimeout.app", type: .email, text: $email)
                    .padding(.bottom, 16)

                customTextField(label: "Password", placeholder: "Your password", type: .password, text: $password)
                    .padding(.bottom, 16)

                if let signInError {
                    Text(signInError)
                        .font(.custom("BricolageGrotesque-Regular", size: 13))
                        .foregroundStyle(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .padding(.horizontal, 16)
        }
        .scrollDismissesKeyboard(.interactively)
        .safeAreaInset(edge: .bottom) {
            BigButton(text: isLoading ? "One second..." : "Log in", canContinue: canContinue && !isLoading) {
                signIn()
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 8)
            .background(.black)
        }
        .enableInjection()
    }

    func signIn() {
        Task {
            isLoading = true
            defer { isLoading = false }
            signInError = nil

            do {
                try await supabase.auth.signIn(
                    email: email.trimmingCharacters(in: .whitespaces),
                    password: password
                )
                completedOnboarding = true
            } catch {
                signInError = error.localizedDescription
            }
        }
    }
}