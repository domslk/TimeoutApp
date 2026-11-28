import SwiftUI
import Inject

struct SignUpWithEmail: View {
    @ObserveInjection var inject
    @State private var email = ""
    @State private var password = ""
    @State private var passFocused = false
    var body: some View {
        
        VStack {
            VStack(spacing: 10) {
                Text("Create your account") 
                    .font(.custom("BricolageGrotesque-Bold", size: 28))

                Text("Just a few details and we're ready to rock!")
                    .font(.custom("BricolageGrotesque-light", size: 16))
                    .foregroundStyle(Color(hex: 0x9c9c9c))
                    
            }
            .padding(.bottom, 20)
            
            customTextField(label: "Email", placeholder: "imstudying@usetimeout.app", type: .email, text: $email)
                .padding(.bottom, 16)
            customTextField(label: "Password", placeholder: "iloveTimeout123!", placeholderEasterEgg: "Make sure it's secure!", type: .password, text: $password) { focused in
                passFocused = focused
            }
                .padding(.bottom, 16)
            if (passFocused) {
                PasswordStrengthCard(password: password)
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
            
            BigButton(text: "Next") {}

        }
        .animation(.easeOut(duration: 0.2), value: password.count >= 8)
        .animation(.easeOut(duration: 0.2), value: passFocused)
        .padding(.horizontal,16)
        .enableInjection()
    }
}