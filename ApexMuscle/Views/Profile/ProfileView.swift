//
//  ProfileView.swift
//  ApexMuscle
//
//  Created by Syed Fahad Rasheed on 2026-06-05.
//

import SwiftUI

struct ProfileView: View {
    
    @ObservedObject var profileStore: ProfileStore
    @State private var isEditing = false
    
    private func calculateBMI() {
        guard let weightValue = Double(profileStore.profile.weight),
              let heightValue = Double(profileStore.profile.height),
              weightValue > 0,
              heightValue > 0 else {
            return
        }

        let heightInMeters = heightValue / 100
        profileStore.profile.bmi = weightValue / (heightInMeters * heightInMeters)

    }
    
    private func bmiCategory() -> String {
        if profileStore.profile.bmi == 0 {
            return "Not calculated"
        } else if profileStore.profile.bmi < 18.5 {
            return "Underweight"
        } else if profileStore.profile.bmi < 25 {
            return "Healthy range"
        } else if profileStore.profile.bmi < 30 {
            return "Overweight"
        } else {
            return "Obesity range"
        }
    }
    var body: some View {
        
        NavigationStack{
               ScrollView{
                   VStack(spacing: 15){
                       
                       Image(systemName: "person.circle.fill")
                           .font(.system(size: 90))                        .foregroundStyle(.red)
                       
                       Text("Your Profile")
                           .font(.largeTitle)
                           .fontWeight(.bold)
                       
                       Button(isEditing ? "Save Profile" : "Edit Profile") {
                           if isEditing {
                               calculateBMI()
                               profileStore.saveProfile()                           }
                              
                           isEditing.toggle()                           }
                       .buttonStyle(.borderedProminent)
                       .tint(.red)
                       // Profile information
                       
                       VStack(alignment: .leading, spacing: 15) {
                           
                           Text("Personal Information")
                           
                               .font(.title2)
                               .fontWeight(.bold)
                           HStack {
                               Text("Name")
                               Spacer()
                               if isEditing {
                                   TextField("Name", text: $profileStore.profile.name)
                                   
                                       .textFieldStyle(.roundedBorder)
                                       .frame(width: 150)
                               } else {
                                   Text(profileStore.profile.name.isEmpty ? "Not Set" : profileStore.profile.name)
                                   
                                       .foregroundStyle(.secondary)
                               }
                           }
                           
                           
                           HStack {
                               Text("Age")
                               Spacer()
                               
                               if isEditing {
                                   TextField("Age", text: $profileStore.profile.age)
                                       .keyboardType(.numberPad)
                                       .textFieldStyle(.roundedBorder)
                                       .frame(width: 100)
                               } else {
                                   Text(profileStore.profile.age.isEmpty ? "Not Set" : profileStore.profile.age)
                                       .foregroundStyle(.secondary)
                               }
                           
                           
                       }
                       
                       
                       
                       HStack {
                           Text("Weight")
                           Spacer()
                           if isEditing {
                               TextField("kg", text: $profileStore.profile.weight)
                               
                                   .keyboardType(.decimalPad)
                                   .textFieldStyle(.roundedBorder)
                                   .frame(width: 100)
                               
                           } else {
                               
                               Text(profileStore.profile.weight.isEmpty ? "Not Set" : "\(profileStore.profile.weight) kg")
                               
                                   .foregroundStyle(.secondary)
                               
                           }
                           
                       }
                       
                       
                       HStack {
                           Text("Height")
                           Spacer()
                           
                           if isEditing {
                               TextField("cm", text: $profileStore.profile.height)
                                   .keyboardType(.decimalPad)
                                   .textFieldStyle(.roundedBorder)
                                   .frame(width: 100)
                           } else {
                               Text(profileStore.profile.height.isEmpty ? "Not Set" : "\(profileStore.profile.height) cm")
                               
                                   .foregroundStyle(.secondary)
                               
                           }
                       }
                      
                   }
                       .padding()
                       .background(Color.gray.opacity(0.1))
                       .clipShape(RoundedRectangle(cornerRadius: 20))
        // Fitness goal

               VStack(alignment: .leading, spacing: 15) {

             Text("Fitness Goal")
                    .font(.title2)
                    .fontWeight(.bold)
                   
                   Picker("Fitness Goal", selection: $profileStore.profile.fitnessGoal) {
                       Text("Build Muscle")
                           .tag("Build Muscle")
                       
                       Text("Lose Fat")
                           .tag("Lose Fat")
                       
                       Text("Maintain Weight")
                           .tag("Maintain Weight")
                       
                       Text("Improve Fitness")
                           .tag("Improve Fitness")
                   }
                   .pickerStyle(.menu)
                   
                   Text("Selected: \(profileStore.profile.fitnessGoal)")                           .foregroundStyle(.secondary)

         
}
                       VStack(alignment: .leading, spacing: 15) {
                           Text("Body Metrics")
                               .font(.title2)
                               .fontWeight(.bold)
                           
                           HStack {
                               Text("BMI")
                               Spacer()
                               if profileStore.profile.bmi > 0 {
                                   VStack(alignment: .trailing) {
                                       Text(String(format: "%.1f", profileStore.profile.bmi))
                                           .fontWeight(.bold)
                                           .foregroundStyle(.red)
                                       
                                       Text(bmiCategory())
                                           .font(.caption)
                                           .foregroundStyle(.secondary)
                                   }
                               } else {
                                   Text("Not calculated")
                                       .foregroundStyle(.secondary)
                               }
                               
                           }
                           
                       }
                    .frame( maxWidth: .infinity,alignment: .leading)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .clipShape( RoundedRectangle(cornerRadius: 20)  )
                       
                       VStack(alignment: .leading, spacing: 15) {
                           
                           Text("Progress")
                               .font(.title2)
                               .fontWeight(.bold)
                           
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
                               Text("Starting Weight")
                               Spacer()
                               
                               if isEditing {
                                   TextField(
                                       "kg",
                                       text: $profileStore.profile.startingWeight
                                   )
                                   .keyboardType(.decimalPad)
                                   .textFieldStyle(.roundedBorder)
                                   .frame(width: 100)
                               } else {
                                   Text(
                                       profileStore.profile.startingWeight.isEmpty
                                       ? "Not Set"
                                       : "\(profileStore.profile.startingWeight) kg"
                                   )
                                   .foregroundStyle(.secondary)
                               }
                           }
                           
                           if let start = Double(profileStore.profile.startingWeight),
                              let current = Double(profileStore.profile.weight) {
                               
                               let change = current - start
                               
                               HStack {
                                   Text("Weight Change")
                                   Spacer()
                                   
                                   Text(String(format: "%.1f kg", change))
                                       .fontWeight(.bold)
                                       .foregroundStyle(
                                           change <= 0 ? .green : .red
                                       )
                               }
                           }
                       }
                       .frame(maxWidth: .infinity, alignment: .leading)
                       .padding()
                       .background(Color.gray.opacity(0.1))
                       .clipShape(RoundedRectangle(cornerRadius: 20))
                       
                   } // VStack ends
                   .padding()
             } // scrollview end
               .navigationTitle("Profile")
        } // end of navigation

    } // end of body
} // end of view

#Preview {

    ProfileView(profileStore: ProfileStore())

}
