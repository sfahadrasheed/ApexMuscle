//
//  ApexMuscleApp.swift
//  ApexMuscle
//
//  Created by Syed Fahad Rasheed on 2026-06-01.
//

import SwiftUI

@main
struct ApexMuscleApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self)
    var appDelegate

    var body: some Scene {
        WindowGroup {
            SplashScreenView()
        }
    }
}
