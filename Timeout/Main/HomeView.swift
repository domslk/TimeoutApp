import SwiftUI
import Inject

struct HomeView: View {
    @ObserveInjection private var inject
    @Environment(UserData.self) private var userData
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    
                }
                .enableInjection()
            }
            .navigationTitle("Timeout")
            .toolbarTitleDisplayMode(.inlineLarge)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    StreakWidget(streak: userData.streak)
                }
            }
        }
    }
}