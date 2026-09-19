import SwiftUI

struct BMICalculatorView: View {
    
    @State private var weight = ""
    @State private var height = ""
    @State private var bmiResult = 0.0
    
    private func calculateBMI() {
        
        guard let weightValue = Double(weight),
              let heightValue = Double(height),
              weightValue > 0,
              heightValue > 0 else {
            return
        }
        
        let heightInMeters = heightValue / 100
        
        bmiResult = weightValue / (heightInMeters * heightInMeters)
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                Text("Calculate Your BMI")
                    .font(.title)
                    .fontWeight(.bold)
                
                Text("Enter your weight and height below to calculate your Body Mass Index (BMI).")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                VStack(alignment: .leading, spacing: 5) {
                    Text("Weight (kg)")
                        .font(.headline)
                    
                    TextField("Please enter your weight", text: $weight)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.roundedBorder)
                }
                .padding(.horizontal)
                
                VStack(alignment: .leading, spacing: 5) {
                    Text("Height (cm)")
                        .font(.headline)
                    
                    TextField("Please enter your height", text: $height)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.roundedBorder)
                }
                .padding(.horizontal)
                
                Button("Calculate BMI") {
                    calculateBMI()
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
                
                if bmiResult > 0 {
                    Text("BMI: \(bmiResult, specifier: "%.1f")")
                        .font(.title2)
                        .fontWeight(.bold)
                } else {
                    Text("BMI: Not calculated")
                        .font(.title2)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("BMI Calculator")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    BMICalculatorView()
}
