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
    @Environment(OnboardingAnswers.self) private var onboardingAnswers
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
            ProfileHeader(name: onboardingAnswers.name ?? "Timeout user", username: "@\(onboardingAnswers.username ?? "user")")
            
            Spacer()
        }
        .toolbar(.hidden, for: .navigationBar)
        .sheet(isPresented: $showSettings) {
            SettingsView()
        }
        .enableInjection()
        
    }

    struct ProfileHeader: View {
        let name: String
        let username: String

        var body: some View {
            HStack {
                Text(name.prefix(1))
                    .font(.custom("BricolageGrotesque-Bold", size: 24))
                    .frame(width: 75, height: 75)
                    .background(Circle().fill(.blue))
                    .padding(.horizontal, 16)

                VStack(alignment: .leading) {
                    Text(name)
                        .font(.custom("BricolageGrotesque-Bold", size: 24))
                    Text(username)
                        .font(.custom("BricolageGrotesque-Regular", size: 16))
                        .foregroundStyle(.gray)
                }
                Spacer()
            }
        }
    }
        
}

#Preview {
    ProfileView()
        .preferredColorScheme(.dark)
}
