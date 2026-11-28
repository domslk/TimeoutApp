import SwiftUI
import Inject

struct BigButton: View {
    @ObserveInjection var inject
    var text: String
    var onTap: (() -> Void)
    var canContinue: Bool = true
    var body: some View {
        Button {
            onTap()
        } label: {
            
            Text(text)
            .font(.custom("BricolageGrotesque-SemiBold", size: 18))
            .frame(maxWidth: .infinity)
            .frame(height: 50)
        }

        .buttonStyle(ChunkyButtonStyle())
        .disabled(!canContinue)
        .enableInjection()

    }
}

