//
//  MainButton.swift
//  Timeout
//
//  Created by Domen on 11/8/26.
//

import SwiftUI

struct nextScreenMainButton<Destination: View>: View {
    var title: String
    var titleAfterBusy: String? = nil
    var canContinue: Bool = true
    @ViewBuilder let nextScreen: Destination
    var onTap: (() -> Void)? = nil
    var doBeforeContinuingWithOnTap: (() async -> Bool)? = nil
    


    @State private var buttonBusy: Bool = false
    @State private var buttonWasBusy = false
    @State private var goNext: Bool = false
    @State private var taskSuccessful: Bool? = nil

    var body: some View {
        Group {
            if let doBeforeContinuingWithOnTap {
                Button {
                    buttonBusy = true
                    buttonWasBusy = true
                    Task {
                        taskSuccessful = await doBeforeContinuingWithOnTap()
                        buttonBusy = false
                        if (taskSuccessful == true) {
                            goNext = true
                        }
                    }
                } label: {
                    Text(
                        buttonBusy ? "One second..." :
                        (buttonWasBusy && taskSuccessful == true) ? titleAfterBusy! : 
                        (!buttonWasBusy || taskSuccessful == false) ? title : 
                        title
                        )
                            .font(.headline)
                            .foregroundStyle(.black)
                            .controlSize(.extraLarge)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                }
                .disabled(buttonBusy)
                .navigationDestination(isPresented: $goNext, destination: { nextScreen })
            } else {
                NavigationLink {
                    nextScreen
                } label: {
                    Text(title)
                        .font(.headline)
                        .foregroundStyle(.black)
                        .controlSize(.extraLarge)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                }
                .simultaneousGesture(TapGesture().onEnded({
                    onTap?()
                }))
            }
            
        }
        
        .buttonStyle(.glassProminent)
        .tint(.white)
        .buttonSizing(.flexible)
        .padding(.horizontal, 16)
        .disabled(!canContinue)
            
    }
}

