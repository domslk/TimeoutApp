//
//  ContentView.swift
//  Timeout
//
//  Created by Domen Slak on 23. 10. 26.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("completedOnboarding") private var completedOnboarding = false
    @Environment(UserData.self) private var userData
    @Environment(ScreenTimeManager.self) private var screenTimeManager
    @Environment(\.scenePhase) private var scenePhase
    var isPreview: Bool = false;
    
    init(isPreview: Bool = false) {
        self.isPreview = isPreview;
    }
    var body: some View {
        Group {
            if completedOnboarding || isPreview {
                TabView {
                    HomeView()
                        .tabItem {
                            Label("Today", systemImage: "clock")
                        }
                    StacksView()
                        .tabItem {
                            Label("Stacks", systemImage: "square.2.layers.3d")
                        }
                    ProfileView()
                        .tabItem {
                            Label("Profile", systemImage: "person")
                        }
                }
                
            } else {
                NavigationStack {
                    OnboardingView();
                }
                
            }
        }
        .onChange(of: scenePhase, initial: true){_,phase in 
            if (phase == .active && completedOnboarding) {
                Task { await userData.pullData(screenTime: screenTimeManager) }
            }
        }
        
    }
}

#Preview {
    ContentView(isPreview: true)
        .preferredColorScheme(.dark)
        .environment(ScreenTimeManager(isPreview: true))

}
