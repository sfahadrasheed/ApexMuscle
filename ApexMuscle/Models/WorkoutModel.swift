//
//  WorkoutModel.swift
//  ApexMuscle
//
//  Created by Syed Fahad Rasheed on 2026-06-10.
//

import Foundation

struct BasicWorkouts: Identifiable{
    let id = UUID()
    let image: String
    let title: String
    let reps: String
    let sets: Int
    let restTime: String
    
}

