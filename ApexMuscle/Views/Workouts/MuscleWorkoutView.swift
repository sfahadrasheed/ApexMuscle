//
//  MuscleWorkoutView.swift
//  ApexMuscle
//

import SwiftUI

struct MuscleWorkoutView: View {
    let muscleName: String
    let workouts: [BasicWorkouts]
    
    func getExerciseImage(for title: String) -> String {
        
        switch title {
            
        // Chest
        case "Barbell Bench Press":
            return "Barbell_Bench_Press"
            
        case "Incline Dumbbell Press":
            return "Incline_Dumbbell_Press"
            
        case "Decline Bench Press":
            return "Decline_Bench_Press"
            
        case "Cable Fly":
            return "Dumbbell_Fly"
            
        case "Push-Ups":
            return "Push_Up"
            
            
        // Back
        case "Pull-Ups":
            return "Pull_Up"
            
        case "Barbell Row":
            return "Barbell_Row"
            
        case "Lat Pulldown":
            return "Lat_Pulldown"
            
        case "Seated Cable Row":
            return "Seated_Cable_Row"
            
            
        // Shoulders
        case "Overhead Press":
            return "Shoulder_Press"
            
        case "Dumbbell Lateral Raise":
            return "Lateral_Raise"
            
        case "Front Raise":
            return "Front_Raise"
            
        case "Rear Delt Fly":
            return "Rear_Delt_Fly"
            
        case "Arnold Press":
            return "Arnold_Press"
            
            
        // Biceps
        case "Barbell Curl":
            return "Bicep_Curl"
            
        case "Hammer Curl":
            return "Hammer_Curl"
            
        case "Preacher Curl":
            return "Bicep_Curl"
            
        case "Concentration Curl":
            return "Bicep_Curl"
            
        case "Cable Curl":
            return "Bicep_Curl"
            
            
        // Triceps
        case "Close Grip Bench Press":
            return "Barbell_Bench_Press"
            
        case "Tricep Pushdown":
            return "Triceps_Pushdown"
            
        case "Overhead Extension":
            return "Overhead_Triceps_Extension"
            
        case "Skull Crushers":
            return "Overhead_Triceps_Extension"
            
        case "Bench Dips":
            return "Triceps_Dips"
            
            
        // Legs
        case "Barbell Squat":
            return "Squat"
            
        case "Leg Press":
            return "Leg_Press"
            
        case "Romanian Deadlift":
            return "Deadlift"
            
        case "Walking Lunges":
            return "Lunges"
            
        case "Standing Calf Raises":
            return "Leg_Extension"
            
            
        // Abs
        case "Crunches":
            return "Crunches"
            
        case "Plank":
            return "Plank"
            
        case "Leg Raises":
            return "Leg_Raises"
            
        default:
            return ""
        }
    }
    
    var body: some View {
        
        ScrollView {
            
            LazyVStack(spacing: 15) {
                
                ForEach(workouts) { workout in
                    
                    VStack(alignment: .leading, spacing: 20) {
                        
                        HStack(spacing: 15) {
                            
                            Image(getExerciseImage(for: workout.title))
                                .resizable()
                                .scaledToFill()
                                .frame(width: 100, height: 100)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                            
                            VStack(alignment: .leading, spacing: 5) {
                                
                                Text(workout.title)
                                    .font(.headline)
                                    .foregroundStyle(.red)
                                
                                Text("Workout Exercise")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            
                            Spacer()
                        }
                        
                        Divider()
                        
                        HStack {
                            
                            VStack(alignment: .leading) {
                                
                                Text("Sets: \(workout.sets)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                
                                Text("Reps: \(workout.reps)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                
                                Text("Rest: \(workout.restTime)")
                                    .font(.headline)
                            }
                        }
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .shadow(
                        color: .black.opacity(0.08),
                        radius: 8,
                        x: 0,
                        y: 4
                    )
                }
            }
            .padding()
        }
        .background(Color.gray.opacity(0.08))
        .navigationTitle(muscleName)
    }
}

#Preview {
    MuscleWorkoutView(
        muscleName: "Chest",
        workouts: chestworkouts
    )
}
