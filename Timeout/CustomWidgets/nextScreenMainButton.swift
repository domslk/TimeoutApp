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

                            .frame(maxWidth: .infinity)

                            .frame(height: 50)

                }
                .disabled(buttonBusy)
                .navigationDestination(isPresented: $goNext, destination: { nextScreen })
            } else {
                NavigationLink {
                    nextScreen
                } label: {
                    Text(title)
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .frame(height: 55)

                }
                .simultaneousGesture(TapGesture().onEnded({
                    onTap?()
                }))
            }
            
        }
        
        .buttonStyle(ChunkyButtonStyle())
        .padding(.horizontal, 16)
        .disabled(!canContinue)
            
    }
}

