//
//  UserProfile.swift
//  ApexMuscle
//
//  Created by Syed Fahad Rasheed on 2026-08-13.
//

import Foundation

struct UserProfile : Codable{
    
    var name : String = ""
    var age : String = ""
    var weight: String = ""
    var height: String = ""
    var fitnessGoal: String = "Goal not set"
    var startingWeight: String = ""
    var bmi: Double = 0

    }
