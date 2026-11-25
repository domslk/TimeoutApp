import Inject
import SwiftUI

struct signInWithGoogleButton: View {
  var action: () -> Void

  @ObserveInjection var inject
  var body: some View {
    Button(action: action) {
      HStack(spacing: 10) {
        Image("google")
          .resizable()
          .renderingMode(.original)
          .scaledToFit()
          .frame(width: 20, height: 20)
        Text("Sign in with Apple")
      }
        .font(.custom("BricolageGrotesque-Bold", size: 17))
        .foregroundStyle(.black)
        .frame(maxWidth: .infinity)
        .frame(height: 56)
        .background(Color(hex: 0xFFFFFF ), in: RoundedRectangle(cornerRadius: 18))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
            .strokeBorder(Color(hex: 0x363636), lineWidth: 1)
        )
        .contentShape(RoundedRectangle(cornerRadius: 16))
      .enableInjection()
    }
        .buttonStyle(.plain)


  }
}
