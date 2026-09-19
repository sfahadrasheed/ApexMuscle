import SwiftUI

struct PremiumWorkoutView: View {
    
    @AppStorage("premiumUnlocked") private var premiumUnlocked = false
    
    @State private var showPaymentScreen = false
    
    var body: some View {
        
        VStack(spacing: 10) {
            
            // Lock or Unlock Icon
            Image(
                systemName: premiumUnlocked
                ? "lock.open.fill"
                : "lock.fill"
            )
            .font(.system(size: 70))
            .foregroundStyle(.red)
            .padding()
            .background(Color.red.opacity(0.1))
            .clipShape(Circle())
            
            // Title
            Text("ApexMuscle Extreme")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            if premiumUnlocked {
                
                // Already Unlocked
                Text("Premium Unlocked")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(.green)
                
                Text("You already have access to Advanced Workouts.")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)
                
                Spacer()
                
                Button("Open Advanced Workouts") {
                    AdvancedWorkoutView()
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
                
            } else {
                
                // Premium Features
                VStack(alignment: .leading, spacing: 18) {
                    
                    Label(
                        "Unlock Advanced workout",
                        systemImage: "checkmark.circle.fill"
                    )
                    .font(.headline)
                    
                    Label(
                        "Powerlifting Programs",
                        systemImage: "checkmark.circle.fill"
                    )
                    
                    Label(
                        "Bodybuilding Programs",
                        systemImage: "checkmark.circle.fill"
                    )
                    
                    Label(
                        "Advanced Muscle Splits",
                        systemImage: "checkmark.circle.fill"
                    )
                    
                    Label(
                        "Progress Tracking",
                        systemImage: "checkmark.circle.fill"
                    )
                    
                    Label(
                        "AI Coach — Coming Soon",
                        systemImage: "checkmark.circle.fill"
                    )
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(Color.gray.opacity(0.1))
                .clipShape(
                    RoundedRectangle(cornerRadius: 20)
                )
                
                Spacer()
                
                // Upgrade Button
                Button {
                    showPaymentScreen = true
                } label: {
                    Text("Upgrade Now")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
            }
        }
        .padding()
        .navigationTitle("Premium")
        .navigationBarTitleDisplayMode(.inline)
        
        .sheet(isPresented: $showPaymentScreen) {
            PaymentView()
        }
    }
}

#Preview {
    PremiumWorkoutView()
}
