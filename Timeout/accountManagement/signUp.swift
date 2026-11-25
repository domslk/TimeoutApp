import SwiftUI
import Inject
import Lottie


struct SignUp: View {
    @ObserveInjection var inject
    @State private var showEmailScreen = false

    var body: some View {
        VStack(spacing: 10) {
            Text("Timeout")
                .font(.custom("BricolageGrotesque-Bold", size: 24))
                .padding(.bottom, 100)
            
            LottieView(animation: .named("emojiScrollingAndGettingLocked"))
                .playing(loopMode: .loop)
                .resizable()
                .frame(width: 180, height: 180)
                .padding(.bottom, 20)

                
            Text("Earn your\nscroll.")
                .font(.custom("BricolageGrotesque-Bold", size:50))
                .multilineTextAlignment(.center)


            Text("Review your flashcards\nto unlock scrolling.")
                .multilineTextAlignment(.center)
                .font(.custom("BricolageGrotesque-Normal", size: 16))
                .foregroundStyle(.gray)
                .padding(.bottom, 50)


            VStack(spacing: 10) {
                signInWithAppleButton(action: {})
                .padding(.horizontal, 16)
                signInWithGoogleButton(action: {})
                .padding(.horizontal, 16)
                signInWithEmailButton(action: {
                    showEmailScreen = true
                })
                .padding(.horizontal, 16)
            }
            
            
            Spacer()

            
        }
        .navigationDestination(isPresented: $showEmailScreen, destination: { SignUpWithEmail() })
        .enableInjection()
    }
}