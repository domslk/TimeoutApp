//
//  TimeoutApp.swift
//  Timeout
//
//  Created by Domen Slak on 23. 10. 26.
//

import SwiftUI
import Inject
import GoogleSignIn
@main
struct TimeoutApp: App {
    @ObserveInjection var inject
    @State private var screenTimeManager = ScreenTimeManager()
    @State private var onboardingAnswers = OnboardingAnswers()
    @State private var userData = UserData()
    init() {
        #if DEBUG
        let bundle = Bundle(path: "/Applications/InjectionNext.app/Contents/Resources/iOSInjection.bundle")
        #endif
    }
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
                .environment(screenTimeManager)
                .environment(onboardingAnswers)
                .environment(userData)
                .onOpenURL { url in
                    GIDSignIn.sharedInstance.handle(url)
                }

        }
        
        
    }
}
