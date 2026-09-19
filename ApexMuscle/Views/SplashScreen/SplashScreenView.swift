//
//  SplashScreenView.swift
//  ApexMuscle
//
//  Created by Syed Fahad Rasheed on 2026-06-05.
//

import SwiftUI

struct SplashScreenView: View {
    @State private var showMenu: Bool = false
    
    var body: some View {
        if showMenu {
            AuthView()
        } else {
            
            ZStack {
                Color.black
                
                Image("SplashScreenView")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                    showMenu = true
                }
            }
        }
    }
}

#Preview {
    SplashScreenView()
}
