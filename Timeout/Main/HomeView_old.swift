//
//  HomeView.swift
//  Timeout
//
//  Created by Domen on 10/26/26.
//

import SwiftUI
import Inject
struct HomeView_old: View {
    @Environment(ScreenTimeManager.self) private var screenTimeManager;
    @Environment(\.scenePhase) private var scenePhase;
    @ObserveInjection private var inject
    var body: some View {
        NavigationStack {
            VStack(spacing: 60) {
                Text(!screenTimeManager.areAppsLocked ? "You're not locked!... yet" : "You're locked!")
                    .font(.largeTitle)
                    .multilineTextAlignment(.center)
                
                if (!screenTimeManager.isMonitoring) {
                    Button {
                        screenTimeManager.startMonitoring();
                        
                    }label: {
                        Text("Start monitoring")
                    }
                    .buttonStyle(.glassProminent)
                }
                
                if (screenTimeManager.areAppsLocked) {
                    Button {
                        screenTimeManager.unlockApps()
                    } label: {
                        Text("Unlock apps")
                    }
                }
                
                
                 
                
            }.onChange(of: scenePhase) {_, phase in
                if phase == .active {
                    screenTimeManager.refreshLockState()
                }
                
            }
            .toolbar {
                if screenTimeManager.isMonitoring {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            screenTimeManager.stopMonitoring()
                        } label: {
                            Image(systemName: "xmark")
                        }
                    }
                }
                
            }

        }
        .enableInjection()
        
        
        
    }
}

#Preview {
    HomeView()
        .preferredColorScheme(.dark)
        .environment(ScreenTimeManager())
}
