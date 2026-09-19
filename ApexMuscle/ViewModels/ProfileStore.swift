//
//  ProfileStore.swift
//  ApexMuscle
//
//  Created by Syed Fahad Rasheed on 2026-08-13.
//

import SwiftUI
import Foundation
import Combine

@MainActor
final class ProfileStore: ObservableObject {
@Published var profile: UserProfile
    private let profileKey = "apexmuscle_user_profile"

init() {
 if let savedData = UserDefaults.standard.data(forKey: profileKey),
    let savedProfile = try? JSONDecoder().decode(
        UserProfile.self,
        from: savedData)
    {
 profile = savedProfile
        } else {
            profile = UserProfile()
        }
    }
    
func saveProfile() {
    if let encodedData = try? JSONEncoder().encode(profile) {
        UserDefaults.standard.set(encodedData, forKey: profileKey)

        }

    }

}
