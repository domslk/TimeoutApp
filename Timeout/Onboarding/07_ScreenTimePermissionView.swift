//
//  ScreenTimePermissionView.swift
//  Timeout
//
//  Created by Domen on 10/27/26.
//

import SwiftUI
import Inject

struct ScreenTimePermissionView: View {
    @Environment(ScreenTimeManager.self) private var screenTimeManager;
    @State private var waitingForApproval = false;
    @ObserveInjection var inject
    
    var body: some View {
        VStack {

            QuestionScreen(
                lottieIcon: "hourglass",
                title: "First, you need to approve screen time",
                subtitle: "Timeout needs this, so we can lock your apps and force you to study",
                onContinue: {},
                customButtonText: "Allow screen time",
                doBeforeContinuing: requestScreenTimeAndReturnSuccess,
                nextScreen: {
                    PickLockingApps()
                },
                content: {}
            )

        }
        .frame(maxHeight: .infinity)
        .enableInjection()
        
    }
    

    func requestScreenTimeAndReturnSuccess() async -> Bool{
        await screenTimeManager.requestPermission()
        return screenTimeManager.isApproved
    }
}


