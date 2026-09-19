//
//  HomeView.swift
//  ApexMuscle
//
//  Created by Syed Fahad Rasheed on 2026-06-05.
//

import SwiftUI

let calculatorColumns = [
    GridItem(.flexible()),
    GridItem(.flexible())
]

struct HomeView: View {
    
    @ObservedObject var profileStore: ProfileStore
    private func goalMessage() -> String {

        

        if profileStore.profile.fitnessGoal == "Build Muscle" {

            return "💪 Your goal is to build muscle. Stay consistent with your workouts and nutrition!"

        } else if profileStore.profile.fitnessGoal == "Lose Fat" {

            return "🔥 Your goal is to lose fat. Focus on your workouts and maintain a balanced diet."

        } else if profileStore.profile.fitnessGoal == "Maintain Weight" {

            return "⚖️ Your goal is to maintain your current weight. Keep your routine consistent!"

        } else {

            return "🏃 Your goal is to improve fitness. Stay active and keep progressing!"

        }

    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    
                    // MARK: - Welcome Section
                    
                    VStack(spacing: 8) {
                        
                        Text(
                            profileStore.profile.name.isEmpty
                            ? "Welcome to ApexMuscle!"
                            : "Welcome, \(profileStore.profile.name)!"
                        )
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        
                        Text("Your fitness journey starts here.")
                            .foregroundStyle(.secondary)
                    }
                    
                    // MARK: - Profile Summary
                    
                    VStack(alignment: .leading, spacing: 15) {
                        
                        Text("Your Summary")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        HStack {
                            Text("Fitness Goal")
                            Spacer()
                            Text(profileStore.profile.fitnessGoal)
                                .foregroundStyle(.secondary)
                        }
                        
                        HStack {
                            Text("Current Weight")
                            Spacer()
                            Text(
                                profileStore.profile.weight.isEmpty
                                ? "Not Set"
                                : "\(profileStore.profile.weight) kg"
                            )
                            .foregroundStyle(.secondary)
                        }
                        
                        HStack {
                            Text("BMI")
                            Spacer()
                            
                            if profileStore.profile.bmi > 0 {
                                Text(
                                    String(
                                        format: "%.1f",
                                        profileStore.profile.bmi
                                    )
                                )
                                .fontWeight(.bold)
                            } else {
                                Text("Not calculated")
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .clipShape(
                        RoundedRectangle(cornerRadius: 20)
                    )
                    Text(goalMessage())

                        .font(.subheadline)

                        .foregroundStyle(.secondary)

                        .padding()

                        .frame(maxWidth: .infinity, alignment: .leading)

                        .background(Color.gray.opacity(0.1))

                        .clipShape(

                            RoundedRectangle(cornerRadius: 15)

                        )
                    
                    
                    // MARK: - Progress

                    VStack(spacing: 15) {
                        
                        Text("Progress")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        HStack {
                            
                            VStack {
                                Text("Starting Weight")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                
                                Text(
                                    profileStore.profile.startingWeight.isEmpty
                                    ? "Not Set"
                                    : "\(profileStore.profile.startingWeight) kg"
                                )
                                .font(.headline)
                            }
                            .frame(maxWidth: .infinity)
                            
                            VStack {
                                Text("Current Weight")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                
                                Text(
                                    profileStore.profile.weight.isEmpty
                                    ? "Not Set"
                                    : "\(profileStore.profile.weight) kg"
                                )
                                .font(.headline)
                            }
                            .frame(maxWidth: .infinity)
                        }
                        
                        if let start = Double(profileStore.profile.startingWeight),
                           let current = Double(profileStore.profile.weight) {
                            
                            let change = current - start
                            
                            Text("Weight Change: \(String(format: "%.1f", change)) kg")
                                .font(.headline)
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.gray.opacity(0.1))
                    .clipShape(
                        RoundedRectangle(cornerRadius: 20)
                    )
                    // MARK: - Quick Calculators

                    VStack(spacing: 15) {
                        
                        Text("Quick Calculators")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        LazyVGrid(columns: calculatorColumns, spacing: 15) {
                            
                            NavigationLink {
                                BMICalculatorView()
                            } label: {
                                VStack(spacing: 10) {
                                    Image(systemName: "figure.stand")
                                        .font(.system(size: 35))
                                    
                                    Text("BMI Calculator")
                                        .font(.headline)
                                }
                                .frame(maxWidth: .infinity)
                                .frame(height: 130)
                                .background(Color.gray.opacity(0.1))
                                .clipShape(RoundedRectangle(cornerRadius: 15))
                            }
                            
                            NavigationLink {
                                ProteinCalculatorView()
                            } label: {
                                VStack(spacing: 10) {
                                    Image(systemName: "fork.knife")
                                        .font(.system(size: 35))
                                    
                                    Text("Protein Intake")
                                        .font(.headline)
                                }
                                .frame(maxWidth: .infinity)
                                .frame(height: 130)
                                .background(Color.gray.opacity(0.1))
                                .clipShape(RoundedRectangle(cornerRadius: 15))
                            }
                            
                            NavigationLink {
                                CalorieCalculatorView()
                            } label: {
                                VStack(spacing: 10) {
                                    Image(systemName: "flame")
                                        .font(.system(size: 35))
                                    
                                    Text("Calorie Calculator")
                                        .font(.headline)
                                }
                                .frame(maxWidth: .infinity)
                                .frame(height: 130)
                                .background(Color.gray.opacity(0.1))
                                .clipShape(RoundedRectangle(cornerRadius: 15))
                            }
                        }
                    }                }
                .padding(20)
            }
            .navigationTitle("Home")
        }
    }
}

#Preview {

    HomeView(profileStore: ProfileStore())

}
