import SwiftUI

struct IntermediateWorkoutView: View {
    
    var body: some View {
        List {
            
            // Chest
            NavigationLink {
                MuscleWorkoutView(
                    muscleName: "Chest",
                    workouts: chestworkouts
                )
            } label: {
                HStack {
                    Image("chest")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    
                    Text("Chest")
                        .font(.headline)
                }
            }
            
            // Back
            NavigationLink {
                MuscleWorkoutView(
                    muscleName: "Back",
                    workouts: backWorkout                )
            } label: {
                HStack {
                    Image("back")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    
                    Text("Back")
                        .font(.headline)
                }
            }
            
            // Shoulders
            NavigationLink {
                MuscleWorkoutView(
                    muscleName: "Shoulders",
                    workouts: shoulderWorkouts                )
            } label: {
                HStack {
                    Image("shoulders")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    
                    Text("Shoulders")
                        .font(.headline)
                }
            }
            
            // Biceps
            NavigationLink {
                MuscleWorkoutView(
                    muscleName: "Biceps",
                    workouts: bicepsWorkouts
                )
            } label: {
                HStack {
                    Image("biceps")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    
                    Text("Biceps")
                        .font(.headline)
                }
            }
            
            // Triceps
            NavigationLink {
                MuscleWorkoutView(
                    muscleName: "Triceps",
                    workouts: tricepsWorkouts
                )
            } label: {
                HStack {
                    Image("triceps")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    
                    Text("Triceps")
                        .font(.headline)
                }
            }
            
            // Legs
            NavigationLink {
                MuscleWorkoutView(
                    muscleName: "Legs",
                    workouts: legWorkouts
                )
            } label: {
                HStack {
                    Image("legs")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    
                    Text("Legs")
                        .font(.headline)
                }
            }
            
            // Abs
            NavigationLink {
                MuscleWorkoutView(
                    muscleName: "Abs",
                    workouts: absWorkout
                )
            } label: {
                HStack {
                    Image("abs")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    
                    Text("Abs")
                        .font(.headline)
                }
            }
        }
        .navigationTitle("Intermediate Workouts")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    IntermediateWorkoutView()
}
