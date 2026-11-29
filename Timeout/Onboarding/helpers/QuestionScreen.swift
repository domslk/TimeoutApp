//
//  QuestionScreen.swift
//  Timeout
//
//  Created by Domen on 11/8/26.
//

import SwiftUI
import Inject
import Lottie


struct QuestionScreen<Content: View, NextScreen: View>: View {
    @ObserveInjection var inject
    var lottieIcon: String? = nil
    var lottieWidth: CGFloat? = nil
    var lottieHeight: CGFloat? = nil
    var title: String
    var subtitle: String? = nil
    var onContinue: (() -> Void)? = nil
    var canContinue = true;
    var customButtonText: String? = nil
    var customButtonTextAfterBusy: String? = nil
    var doBeforeContinuing: (() async -> Bool)? = nil
    @ViewBuilder let nextScreen: NextScreen
    @ViewBuilder let content: Content
    


    var body: some View {
        VStack {
            VStack(spacing: 50) {

                VStack(spacing: 10) {

                    if let lottieIcon {

                         LottieView(animation: .named(lottieIcon))
                            .playing(loopMode: .loop)
                            .resizable()
                            .frame(width: lottieWidth ?? 180, height: lottieHeight ?? 180)
                            .padding(.bottom, 20)
                    }
                    

                    Text(title)
                        .font(.custom("BricolageGrotesque-Bold", size: 25))
                        .multilineTextAlignment(.center)
                        
                    
                    if let subtitle {
                        Text(subtitle)
                            .foregroundStyle(.gray)
                            .font(.custom("BricolageGrotesque-Regular", size: 16))
                            .multilineTextAlignment(.center)
                    }
                    
                }
                .padding(.horizontal, 16)
                .padding(.top, 60)

                content

            }
            
            
            
            Spacer()
            
            nextScreenMainButton(title: customButtonText ?? "Continue", titleAfterBusy: customButtonTextAfterBusy ?? "Continue", canContinue: canContinue, nextScreen: {
                nextScreen
            }, onTap: onContinue, doBeforeContinuingWithOnTap: doBeforeContinuing)
            
            
            
        }
        .enableInjection()
        
        
        
    }
}

