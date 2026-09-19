import SwiftUI

struct ProteinCalculatorView: View {
    
    @State private var weight: Double = 0
    @State private var protienResult: Double = 0
    
    private func calculateProtien() {
        guard weight > 0 else { return }
        
        protienResult = weight * 2.5
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                // Title
                Text("Calculate Your Protein Intake")
                    .font(.title)
                    .fontWeight(.bold)
                
                // Instructions
                Text("Enter your body weight below to calculate your recommended daily protein intake.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                // Weight
                VStack(alignment: .leading, spacing: 5) {
                    Text("Weight (kg)")
                        .font(.headline)
                    
                    TextField(
                        "Please enter your weight",
                        value: $weight,
                        format: .number
                    )
                    .keyboardType(.decimalPad)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                .padding(.horizontal)
                
                // Calculate Button
                Button("Calculate Protein") {
                    calculateProtien()
                }
                .buttonStyle(.borderedProminent)
                
                // Result
                Text("Daily Protein: \(protienResult, specifier: "%.0f")g")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Spacer()
            }
            .padding()
            .navigationTitle("Protein Calculator")
        }
    }
}

#Preview {
    ProteinCalculatorView()
}
