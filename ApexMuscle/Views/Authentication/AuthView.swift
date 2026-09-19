//
//  AuthView.swift
//  ApexMuscle
//
//  Created by Syed Fahad Rasheed on 2026-09-15.
//

import SwiftUI
import FirebaseAuth

struct AuthView: View {
    
    @State private var isLoggedIn = false
    
    var body: some View {
        
        Group {
            
            if isLoggedIn {
                ContentView()
            } else {
                LoginView {
                    isLoggedIn = true
                }
            }
        }
        .onAppear {
            
            Auth.auth().addStateDidChangeListener { auth, user in
                
                if user != nil {
                    isLoggedIn = true
                } else {
                    isLoggedIn = false
                }
            }
        }
    }
}

#Preview {
    AuthView()
}
