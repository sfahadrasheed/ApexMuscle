//
//  HydrationGuideView.swift
//  ApexMuscle
//
//  Created by Syed Fahad Rasheed on 2026-06-09.
//

import SwiftUI

struct HydrationGuideView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20){
            
            Text("Hydration Guide")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("💧 Drink 2-4 liters of water daily")
            Text("💧 Drink water before workouts")
            Text("💧 Stay hydrated throughout the day")
            Text("💧 Increase water intake during summer")
        }
        .padding()

        .navigationTitle(Text("Hydration"))
        Spacer()
        ScrollView(){
            Group{
                Text("💧 Why Your Body Needs Hydration")
                    .font(Font.body.bold())
                Text("Water makes up about 60% of your body weight and is the absolute engine behind your performance, recovery, and daily energy. If you are dehydrated, your muscles can't perform at their peak. Dehydration can also cause fatigue, dizziness, headaches, and irritability.")
                
            }
            .padding()

            Group{
                Text("Peak Athletic Performance")
                    .font(Font.body.bold())
                Text("Prevents Muscle Cramps: Dehydrated muscles are prone to cramping, fatigue, and structural damage. Staying hydrated keeps your muscles lubricated and firing properly.")
                
                    .font(.body)
                    .padding()

                    Text("Boosts Endurance: Even a minor 2% drop in body water can lead to a 20% drop in athletic performance and workout capacity.")
                    .font(.body)
                    .padding()

                    Text("Joint Lubrication: Water acts as a shock absorber for your joints and spine, protecting them during heavy lifts and high-impact cardio.")
                    .padding()
                }
            }
        }
    }


#Preview {
    HydrationGuideView()
}
