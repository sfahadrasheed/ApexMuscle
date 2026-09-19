import SwiftUI

struct CalorieCalculatorView: View {
    
    @State private var age: Double = 0.0
    @State private var weight: Double = 0.0
    @State private var height: Double = 0.0
    @State private var calorieResult: Double = 0.0
    
    private func calorieCalculator() {
        guard age > 0 else { return }
        
        calorieResult = 10 * weight + 6.25 * height - 5 * age + 5
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                // Title
                Text("Calculate Your Daily Calories")
                    .font(.title)
                    .fontWeight(.bold)
                
                // Instructions
                Text("Enter your age, weight, and height below to estimate your daily calorie needs.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                // Age
                VStack(alignment: .leading, spacing: 5) {
                    Text("Age")
                        .font(.headline)
                    
                    TextField(
                        "Please enter your age",
                        value: $age,
                        format: .number
                    )
                    .keyboardType(.numberPad)
                    .textFieldStyle(.roundedBorder)
                }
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
                    .textFieldStyle(.roundedBorder)
                }
                .padding(.horizontal)
                
                // Height
                VStack(alignment: .leading, spacing: 5) {
                    Text("Height (cm)")
                        .font(.headline)
                    
                    TextField(
                        "Please enter your height",
                        value: $height,
                        format: .number
                    )
                    .keyboardType(.decimalPad)
                    .textFieldStyle(.roundedBorder)
                }
                .padding(.horizontal)
                
                // Calculate Button
                Button("Calculate Calories") {
                    calorieCalculator()
                }
                .buttonStyle(.borderedProminent)
                
                // Result
                Text("Daily Calories: \(calorieResult, specifier: "%.0f") kcal")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Spacer()
            }
            .padding()
            .navigationTitle("Calorie Calculator")
        }
    }
}

#Preview {
    CalorieCalculatorView()
}
