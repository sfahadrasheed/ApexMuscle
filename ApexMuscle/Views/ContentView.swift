//
//  ContentView.swift
//  ApexMuscle
//
//  Created by Syed Fahad Rasheed on 2026-06-01.
//

import SwiftUI
struct ContentView: View {
    @StateObject private var profileStore = ProfileStore()
    @AppStorage("darkModeOn") private var darkModeOn = false
    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Color.red
                    .ignoresSafeArea(edges: .top) // Fills the status bar area with red
                Text("ApexMuscle")
                                        .font(.title)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white) // Makes the title readable on red
                                        .padding(.vertical, 12)
                                        
                                }
            .frame(height: 100)
                TabView {
                    
                    HomeView(profileStore: profileStore)
                        .tabItem {
                            Label("Home", systemImage: "house")
                            
                        }
                    NutritionView()
                        .tabItem {
                            Label("Nutrition", systemImage: "fork.knife")
                        }
                    
                    ProfileView(profileStore: profileStore)                        .tabItem {
                            Label("Profile", systemImage: "person")
                        }
                    
                    
                    WorkoutsView()
                        .tabItem {
                            Label("Workouts", systemImage: "figure.strengthtraining.traditional")
                        }
                    
                    SettingsView()
                        .tabItem {
                            Label("Settings", systemImage: "gear")
                            
                        }
                    
                }
                
                
                .tint(Color.red)
                
            }
        .preferredColorScheme(darkModeOn ? .dark : .light)
        }
    
    
}


#Preview {
    ContentView()
        .preferredColorScheme(.light)
    
}
