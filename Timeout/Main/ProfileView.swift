//
//  ProfileView.swift
//  Timeout
//
//  Created by Domen on 11/1/26.
//

import SwiftUI
import Inject


func formatMinutes(_ minutes: Int) -> String {
    let hours = minutes / 60
    let mins = minutes % 60

    if hours == 0 {
        return "\(mins)m"
    } else if mins == 0 {
        return "\(hours)h"
    } else {
        return "\(hours)h \(mins)m"
    }
}
struct ProfileView: View {
    @State private var showSettings = false;
    @ObserveInjection private var inject
    @Environment(UserData.self) private var userData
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
            ProfileHeader(name: userData.name ?? "Timeout user", username: "@\(userData.username ?? "user")")
                .padding(.bottom, 16)
            QuickStats(streak: userData.streak, bestStreak: userData.bestStreak, learningTimeThisWeek: formatMinutes(userData.learningTimeThisWeekMinutes))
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



    struct QuickStats: View {
        let streak: String
        let bestStreak: String
        let learningTimeThisWeek: String

        var body: some View {
            HStack {
                QuickCard(data: streak, text: "Day streak")
                Divider().frame(height: 36)
                QuickCard(data: bestStreak, text: "Best streak")
                Divider().frame(height: 36)
                QuickCard(data: learningTimeThisWeek, text: "This week")
            }
            .padding(.vertical, 18)
            .padding(.horizontal, 16)
            .background(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(Color(hex: 0x1c1c1e))
            )
            .padding(.horizontal,16)
        }
    }

    struct QuickCard: View {
        let data: String
        let text: String

        var body: some View {
            VStack(spacing: 10) {
                Text(data)
                .font(.custom("BricolageGrotesque-Bold", size: 26))
                Text(text)
                .font(.custom("BricolageGrotesque-Regular", size: 15))
                .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity)
        }


    }



        
}

#Preview {
    ProfileView()
        .preferredColorScheme(.dark)
}
