import SwiftUI

struct AdvancedWorkoutView: View {
    
    var body: some View {
        List {
            
            NavigationLink("Advanced Chest") {
                MuscleWorkoutView(
                    muscleName: "Advanced Chest",
                    workouts: chestworkouts
                )
            }
            
            NavigationLink("Advanced Back") {
                MuscleWorkoutView(
                    muscleName: "Advanced Back",
                    workouts: backWorkout
                )
            }
            
            NavigationLink("Advanced Shoulders") {
                MuscleWorkoutView(
                    muscleName: "Advanced Shoulders",
                    workouts: shoulderWorkouts
                )
            }
            
            NavigationLink("Advanced Biceps") {
                MuscleWorkoutView(
                    muscleName: "Advanced Biceps",
                    workouts: bicepsWorkouts
                )
            }
            
            NavigationLink("Advanced Triceps") {
                MuscleWorkoutView(
                    muscleName: "Advanced Triceps",
                    workouts: tricepsWorkouts
                )
            }
            
            NavigationLink("Advanced Legs") {
                MuscleWorkoutView(
                    muscleName: "Advanced Legs",
                    workouts: legWorkouts
                )
            }
            
            NavigationLink("Advanced Abs") {
                MuscleWorkoutView(
                    muscleName: "Advanced Abs",
                    workouts: absWorkout
                )
            }
        }
        .navigationTitle("Advanced Workouts")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    AdvancedWorkoutView()
}
