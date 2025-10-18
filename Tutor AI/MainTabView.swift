//
//  MainTabView.swift
//  Tutor AI
//
//  Created by Aidan Golikov on 10/15/25.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            NavigationStack {
                HomeView()
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }

            // Middle tab (camera) highlighted
            NavigationStack {
                HomeView() // For now, route to Home; you can swap to capture later.
            }
            .tabItem {
                Image(systemName: "camera.circle.fill")
                Text(" ")
            }

            NavigationStack {
                SettingsPlaceholderView()
            }
            .tabItem {
                Image(systemName: "gearshape.fill")
                Text("Settings")
            }
        }
        .tint(.brandBlue)
    }
}

private struct SettingsPlaceholderView: View {
    var body: some View {
        Text("Settings")
            .navigationTitle("Settings")
    }
}

#Preview {
    MainTabView()
}
