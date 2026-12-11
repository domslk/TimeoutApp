import SwiftUI
import Inject

struct HomeView: View {
    @ObserveInjection private var inject
    var body: some View {
        VStack {
            HStack {
                Text("Timeout")
                    .font(.custom("BricolageGrotesque-Bold", size: 36))
                Spacer()
                StreakWidget(streak: 10)
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)


            Spacer()
        }
        .enableInjection()
        
    }
}