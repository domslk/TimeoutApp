//
//  SettingsView.swift
//  Timeout
//
//  Created by Domen on 11/1/26.
//

import SwiftUI
import FamilyControls
import Supabase

struct SettingsView: View {
    
    @Environment(\.dismiss) private var dismiss
    let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0";
    
    @State var showLockingAppsPicker = false;
    @Environment(ScreenTimeManager.self) private var screenTimeManager;
    @Environment(UserData.self) private var userData
    @State private var position = 1.0

    @AppStorage("completedOnboarding") private var completedOnboarding = false
    @State private var confirmSignOut = false

    

    func minutes(for position: Double) -> Int {
        position == 0 ? 1 : Int(position) * 5
    }

    func position(for minutes: Double) -> Double {
        minutes == 1 ? 0 : max(min(Double(minutes) / 5, 6), 0)
    } 
    
    var body: some View {
        @Bindable var screenTimeManager = screenTimeManager;
        NavigationStack {
            VStack(spacing: 20) {
                List {
                    Section("Locking"){
                        Button {
                            showLockingAppsPicker = true;
                        }label: {
                            Text("Change locking apps")
                        }
                        
                        VStack(spacing: 10) {
                            let m = minutes(for: position)
                            Text("Lock every \(m) \(m == 1 ? "minute" : "minutes")")
                            Slider(value: $position, in: 0...6, step: 1) {isEditing in
                                if (!isEditing) {
                                    screenTimeManager.timeToLock = minutes(for: position)
                                    screenTimeManager.startMonitoring()
                                    Task {
                                        try await userData.updateLockingTime(minutes(for: position))
                                    }
                                }
                            }   
                                .onAppear() {
                                    position = position(for: Double(screenTimeManager.timeToLock))
                                }
                        }
                        
                    }
                    Section("About"){
                        HStack {
                            Text("Version")
                            Spacer()
                            Text(version)
                            
                        }
                    }

                    Section("Account") {
                        HStack {
                            Button("Sign out", role: .destructive) {
                                confirmSignOut = true
                            }
                            .confirmationDialog("Sign out of Timeout?", isPresented: $confirmSignOut, titleVisibility: .visible) {
                                Button("Sign out", role: .destructive) {
                                    Task {
                                        try? await supabase.auth.signOut()
                                        userData.name = nil
                                        userData.username = nil
                                        completedOnboarding = false
                                    }
                                }
                            }
                        }
                    }
                }
                
            }
            .familyActivityPicker(isPresented: $showLockingAppsPicker, selection: $screenTimeManager.lockedSelection)
            .navigationTitle("Timeout Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                    }
                }
            }
        }
        
        
        
    }   
}

#Preview {
    SettingsView()
        .preferredColorScheme(.dark)
        .environment(ScreenTimeManager(isPreview: true))
}
