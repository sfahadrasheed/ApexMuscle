import SwiftUI

struct PaymentConfirmationView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @AppStorage("premiumUnlocked") private var premiumUnlocked = false
    
    var body: some View {
        VStack(spacing: 25) {
            
            Spacer()
            
            // Success Icon
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 90))
                .foregroundStyle(.green)
            
            // Confirmation Title
            Text("Payment Confirmed!")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Your ApexMuscle Premium purchase was successful.")
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            // Unlock Message
            VStack(spacing: 10) {
                
                Image(systemName: "lock.open.fill")
                    .font(.system(size: 40))
                    .foregroundStyle(.red)
                
                Text("Advanced Workouts Unlocked")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(.red)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.red.opacity(0.1))
            .clipShape(
                RoundedRectangle(cornerRadius: 20)
            )
            
            Spacer()
            
            // Continue Button
            Button("Continue") {
                
                premiumUnlocked = true
                
                dismiss()
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
            .font(.headline)
        }
        .padding()
        .navigationTitle("Payment Confirmed")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    PaymentConfirmationView()
}
