import SwiftUI
import Inject
import Supabase

struct SignUpWithEmail: View {
    @ObserveInjection var inject
    @State private var email = ""
    @State private var password = ""
    @State private var passFocused = false
    @State private var showEmailInvalidError = false
    @State private var keyboardVisible = false
    @State private var goSignIn = false


    // ============= supabase stuff for email login ===================

    @State private var isLoading = false
    @State private var signUpError: String?
    @State private var goVerify = false


    // ================================================================
    
    var body: some View {
        let canContinue = !email.isEmpty && PasswordStrength(password: password).meetsRequirements && emailValid(email: email)
        ScrollViewReader { proxy in
            ScrollView {
                VStack {
                    VStack(spacing: 10) {
                        Text("Create your account") 
                            .font(.custom("BricolageGrotesque-Bold", size: 28))

                        Text("Just a few details and we're ready to rock!")
                            .font(.custom("BricolageGrotesque-light", size: 16))
                            .foregroundStyle(Color(hex: 0x9c9c9c))
                            
                    }
                    .padding(.vertical, 40)
                    
                    customTextField(label: "Email", placeholder: "imstudying@usetimeout.app", type: .email, text: $email)
                        .padding(.bottom, 16)
                    
                    if (showEmailInvalidError) {
                        Text("This email is not valid. Try again with another")
                            .font(.custom("BricolageGrotesque-Regular", size: 13))
                            .padding(.bottom, 16)
                            .foregroundStyle(.red)
                    }
                    

                    customTextField(label: "Password", placeholder: "iloveTimeout123!", placeholderEasterEgg: "Make sure it's secure!", type: .password, text: $password) { focused in
                        passFocused = focused
                    }
                        .padding(.bottom, 16)
                    
                    
                    if (passFocused) {
                        PasswordStrengthCard(password: password)
                        .id("strengthCard")
                        .transition(.opacity.combined(with: .move(edge: .top)))
                        .padding(.bottom, 16)
                    }

                    if let signUpError {
                        Text(signUpError)
                             .font(.custom("BricolageGrotesque-Regular", size: 13))
                            .foregroundStyle(.red)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    

                    


                }
                .animation(.easeOut(duration: 0.2), value: password.count >= 8)
                .animation(.easeOut(duration: 0.2), value: passFocused)
                .padding(.horizontal,16)
            }
            .enableInjection()
            .scrollDismissesKeyboard(.interactively)
            .safeAreaInset(edge: .bottom) {
                VStack {
                    if (!keyboardVisible) {
                        Button {
                            goSignIn = true
                        } label: {
                            Text("Already a Timeout user?")
                            .foregroundStyle(.white)
                            .font(.custom("BricolageGrotesque-SemiBold", size: 16))
                        }
                        .transition(.opacity)
                    }
                    
                    BigButton(text: isLoading ? "One second..." : "Next", canContinue: canContinue && !isLoading) {
                        signUp()
                    }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 8)
                        .background(.black)
                        
                }
                .animation(.easeOut(duration: 0.2), value: keyboardVisible)

            }
            .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillShowNotification)) { _ in
                keyboardVisible = true
            }
            .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification)) { _ in
                keyboardVisible = false
            }
            .onChange(of: passFocused, { _, focused in
            guard focused else {return}
            if !emailValid(email: email) {
                showEmailInvalidError = true
            }
            Task {
                try? await Task.sleep(for: .milliseconds(300))
                withAnimation(.easeOut(duration: 0.25)) {
                    proxy.scrollTo("strengthCard", anchor: .bottom)
                }
            }
         })
            .navigationDestination(isPresented: $goVerify){
                VerifyEmailView(email: email)
            }
            .navigationDestination(isPresented: $goSignIn) {
                SignInWithEmail()
            }
            .onChange(of: email) {
                showEmailInvalidError = false
            }
        }
        
    }


    func emailValid(email: String) -> Bool {
        let trimmed = email.trimmingCharacters(in: .whitespaces);
        guard !trimmed.contains(" ") else {return false}

        let parts = trimmed.split(separator: "@")
        guard parts.count == 2 else {return false}

        let domain = parts[1]
        return domain.contains(".") && !domain.hasPrefix(".") && !domain.hasSuffix(".")
    }


    func signUp() {
        Task {
            isLoading = true
            defer { isLoading = false }
            signUpError = nil

            do {
                let response = try await supabase.auth.signUp(
                    email: email.trimmingCharacters(in: .whitespaces),
                    password: password
                )

                if response.session == nil {
                    goVerify = true
                } else {
                    // logged in
                }
            } catch {
                signUpError = error.localizedDescription
            }
        }
    }
}