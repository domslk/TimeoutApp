import Inject
import SwiftUI

struct signInWithEmailButton: View {
  var action: () -> Void

  @ObserveInjection var inject
  var body: some View {
    Button(action: action) {
      HStack(spacing: 10) {
        Image(systemName: "envelope")
        Text("Sign in with email")
      }
        .font(.custom("BricolageGrotesque-Bold", size: 17))
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
        .frame(height: 56)
        .background(Color(hex: 0x000000 ), in: RoundedRectangle(cornerRadius: 18))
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
