//
//  ContentView.swift
//  Timeout
//
//  Created by Domen Slak on 23. 10. 26.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("completedOnboarding") private var completedOnboarding = false
    var isPreview: Bool = false;
    
    init(isPreview: Bool = false) {
        self.isPreview = isPreview;
    }
    var body: some View {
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
}

#Preview {
    ContentView(isPreview: true)
        .preferredColorScheme(.dark)
        .environment(ScreenTimeManager(isPreview: true))

}
