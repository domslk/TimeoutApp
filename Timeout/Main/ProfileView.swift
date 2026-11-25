//
//  ProfileView.swift
//  Timeout
//
//  Created by Domen on 11/1/26.
//

import SwiftUI

struct ProfileView: View {
    @State private var showSettings = false;
    
    
    var body: some View {
        NavigationStack {
            Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
                .toolbar() {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            showSettings = true;
                        } label: {
                             Image(systemName: "gearshape")
                        }
                    }
                }
                .sheet(isPresented: $showSettings) {
                    SettingsView()
                }
        }
        
    }
        
}

#Preview {
    ProfileView()
        .preferredColorScheme(.dark)
}
