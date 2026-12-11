import SwiftUI
import Inject

struct StreakWidget: View {
    let streak: Int

    @ObserveInjection private var inject
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "flame.fill")
                .foregroundStyle(Color(hex: 0xFFA600))
            Text("\(streak)")
                .foregroundStyle(.white)
                .contentTransition(.numericText())
        }
        .font(.custom("BricolageGrotesque-SemiBold", size: 18))
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
        .background(
            Capsule().fill(Color.white.opacity(0.1))
        )
        .overlay(
            Capsule().strokeBorder(Color.white.opacity(0.15), lineWidth: 1)
        )
        .enableInjection()
    }
}