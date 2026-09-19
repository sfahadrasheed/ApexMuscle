import SwiftUI

struct WorkoutsView: View {
    
    @AppStorage("premiumUnlocked") private var premiumUnlocked = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                NavigationLink("Beginner Workouts") {
                    BeginnerWorkoutView()
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
                
                NavigationLink("Intermediate Workouts") {
                    IntermediateWorkoutView()
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
                
                if premiumUnlocked {
                    
                    NavigationLink("Advanced Workouts 🔓") {
                        AdvancedWorkoutView()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.red)
                    
                } else {
                    
                    NavigationLink("Advanced Workouts 🔒") {
                        PremiumWorkoutView()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.red)
                }
            }
            .padding()
            .navigationTitle("Workouts")
        }
    }
}

#Preview {
    WorkoutsView()
}
