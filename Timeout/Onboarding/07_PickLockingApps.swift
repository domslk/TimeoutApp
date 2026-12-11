//
//  PickLockingApps.swift
//  Timeout
//
//  Created by Domen on 10/28/26.
//

import SwiftUI
import FamilyControls
import Inject

struct PickLockingApps: View {
    @State private var showPicker = false;
    @State private var pickerContinuation: CheckedContinuation<Void, Never>?
    @AppStorage("completedOnboarding") private var completedOnboarding = false;
    @Environment(ScreenTimeManager.self) private var screenTimeManager;
    @State private var enableContinue = false;
    @ObserveInjection var inject
    var body: some View {
        @Bindable var screenTimeManager = screenTimeManager;
        
        VStack(spacing: 10) {

            QuestionScreen(
                lottieIcon: "emojiPickingApps",
                lottieWidth: 300,
                lottieHeight: 300,
                title: "Now, select the apps or categories you want blocked.",
                subtitle: "Timeout needs this, so we can lock your apps and force you to study",
                onContinue: {},
                customButtonText: "Select apps",
                doBeforeContinuing: appSelection,
                nextScreen: {
                    UsernameView()
                },
                content: {}
            )
        }
        .familyActivityPicker(isPresented: $showPicker, selection: $screenTimeManager.lockedSelection)
        .onChange(of: showPicker) { _, isShowing in 
            guard !isShowing else {return}
            pickerContinuation?.resume()
            pickerContinuation = nil
        }
        .enableInjection()
    }

    func appSelection() async->Bool {
        await withCheckedContinuation{ continuation in
            pickerContinuation = continuation
            showPicker = true
        }
        return true
    }
        
}

#Preview {
    PickLockingApps()
        .environment(ScreenTimeManager())
        .preferredColorScheme(.dark)
}
