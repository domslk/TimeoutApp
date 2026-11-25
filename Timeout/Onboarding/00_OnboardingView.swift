//
//  OnboardingView.swift
//  Timeout
//
//  Created by Domen on 10/26/26.
//

import SwiftUI
import Inject

struct OnboardingView: View {
    @ObserveInjection var inject
    var body: some View {
        VStack() {
            Text("Timeout")
                .font(.custom("BricolageGrotesque-Bold", size: 24))
            Spacer()
            
            VStack(spacing: 40) {
                Image("apps")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity, maxHeight: 180)
                    .shadow(color: .white.opacity(0.2), radius: 20)
                
                VStack(spacing: 10) {
                    Text("Earn the scroll.")
                        .font(.custom("BricolageGrotesque-Bold", size: 50))
                    Text("Lock your apps & unlock them by studying.")
                        .foregroundStyle(.gray)
                        .font(.custom("BricolageGrotesque-Regular", size: 16))
                }
                
            }
            
            Spacer()
            
            
            VStack(spacing: 30) {
                nextScreenMainButton(title: "Let's go!") {
                    phoneTimePerDay()
                    //ScreenTimePermissionView()
                }
                
                Text("By pressing \"Let's go!\" you agree to keep studying and get excellent grades")
                    .foregroundStyle(.gray) 
                    .font(.custom("BricolageGrotesque-Regular", size: 13))
                    .multilineTextAlignment(.center)
                    
            }
            .padding(.bottom, 20)
            
            
            
        }
        .enableInjection()
            
        
        
    }
}

#Preview {
    OnboardingView()
        .preferredColorScheme(.dark)
        .environment(ScreenTimeManager(isPreview: true))
}
