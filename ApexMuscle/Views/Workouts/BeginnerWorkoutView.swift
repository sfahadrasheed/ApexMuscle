import SwiftUI

let columns = [
    GridItem(.flexible()),
    GridItem(.flexible())
]

struct MuscleGroup: Identifiable {
    
    let id = UUID()
    let musimage: String
    let title: String
}

let muscleGroups = [
    
    MuscleGroup(musimage: "chest", title: "Chest"),
    
    MuscleGroup(musimage: "back", title: "Back"),
    
    MuscleGroup(musimage: "shoulders", title: "Shoulders"),
    
    MuscleGroup(musimage: "biceps", title: "Biceps"),
    
    MuscleGroup(musimage: "triceps", title: "Triceps"),
    
    MuscleGroup(musimage: "legs", title: "Legs"),
    
    MuscleGroup(musimage: "abs", title: "Abs")
]

func getWorkoutData(for muscle: String) -> [BasicWorkouts] {
    
    switch muscle {
        
    case "Chest":
        return chestworkouts
        
    case "Back":
        return backWorkout
        
    case "Shoulders":
        return shoulderWorkouts
        
    case "Biceps":
        return bicepsWorkouts
        
    case "Triceps":
        return tricepsWorkouts
        
    case "Legs":
        return legWorkouts
        
    case "Abs":
        return absWorkout
        
    default:
        return []
    }
}

struct BeginnerWorkoutView: View {
    
    var body: some View {
        NavigationStack {
            
            VStack {


                Spacer()
                    .frame(height: 15)

                LazyVGrid(columns: columns, spacing: 15) {
                    
                    ForEach(muscleGroups) { muscle in
                        
                        NavigationLink {
                            MuscleWorkoutView(
                                muscleName: muscle.title,
                                workouts: getWorkoutData(
                                    for: muscle.title
                                )
                            )
                        } label: {
                            
                            VStack(spacing: 8) {
                                
                                Image(muscle.musimage)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(
                                        maxWidth: .infinity,
                                        minHeight: 120,
                                        maxHeight: 120
                                    )
                                    .clipShape(
                                        RoundedRectangle(
                                            cornerRadius: 20
                                        )
                                    )
                                
                                Text(muscle.title)
                                    .font(.headline)
                                    .foregroundStyle(.primary)
                            }
                            .frame(
                                maxWidth: .infinity,
                                minHeight: 155
                            )
                            .background(
                                Color.gray.opacity(0.1)
                            )
                            .clipShape(
                                RoundedRectangle(
                                    cornerRadius: 20
                                )
                            )
                        }
                    }
                }
            }
            .padding()
            .navigationTitle("Beginner Workouts")
            .navigationBarTitleDisplayMode(.inline)        }
    }
}

#Preview {
    BeginnerWorkoutView()
}
