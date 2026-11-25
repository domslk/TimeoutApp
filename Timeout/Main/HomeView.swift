//
//  HomeView.swift
//  Timeout
//
//  Created by Domen on 10/26/26.
//

import SwiftUI

struct HomeView: View {
    @Environment(ScreenTimeManager.self) private var screenTimeManager;

    @Environment(\.scenePhase) private var scenePhase;
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 60) {
                Text(!screenTimeManager.areAppsLocked ? "You're not locked!... yet" : "You're locked!")
                    .font(.largeTitle)
                    .multilineTextAlignment(.center)
                
                    .toolbar(content: {
                        ToolbarItem(placement: .topBarTrailing) {
                            Button {
                                // do something
                            } label: {
                                Image(systemName: "gearshape")
                            }
                        }
                    })
                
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

            
            
            
        }
        
        
        
    }
}

#Preview {
    HomeView()
        .preferredColorScheme(.dark)
        .environment(ScreenTimeManager())
}
