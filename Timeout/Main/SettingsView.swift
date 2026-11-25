//
//  SettingsView.swift
//  Timeout
//
//  Created by Domen on 11/1/26.
//

import SwiftUI
import FamilyControls


struct SettingsView: View {
    
    @Environment(\.dismiss) private var dismiss
    let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0";
    
    @State var showLockingAppsPicker = false;
    @Environment(ScreenTimeManager.self) private var screenTimeManager;
    
    @State private var position = 1.0
    
    func minutes(for position: Double) -> Int {
        position == 0 ? 1 : Int(position) * 5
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
                            Slider(value: $position, in: 0...12, step: 1)
                                .onChange(of: position) {
                                    screenTimeManager.timeToLock = minutes(for: position)
                                    screenTimeManager.startMonitoring()
                                }
                                .onAppear() {
                                    position = Double(screenTimeManager.timeToLock)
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
