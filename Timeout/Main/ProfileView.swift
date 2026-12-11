//
//  ProfileView.swift
//  Timeout
//
//  Created by Domen on 11/1/26.
//

import SwiftUI
import Inject
struct ProfileView: View {
    @State private var showSettings = false;
    @ObserveInjection private var inject
    
    var body: some View {
        NavigationStack {
            HStack {
                Text("Profile")
                    .font(.custom("BricolageGrotesque-Bold", size: 36))
                Spacer()
                Button {
                    showSettings = true
                } label: {
                    Image(systemName: "gearshape.fill")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(.primary)
                        .frame(width: 44, height: 44)
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
            Spacer()
            Text("Hello world")
            Spacer()
        }
        .toolbar(.hidden, for: .navigationBar)
        .sheet(isPresented: $showSettings) {
            SettingsView()
        }
        .enableInjection()
        
    }
        
}

#Preview {
    ProfileView()
        .preferredColorScheme(.dark)
}
