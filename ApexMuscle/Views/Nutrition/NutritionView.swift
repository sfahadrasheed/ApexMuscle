//
//  NutritionView.swift
//  ApexMuscle
//
//  Created by Syed Fahad Rasheed on 2026-06-05.
//

import SwiftUI

struct NutritionView: View {
    var body: some View {
        NavigationStack{
            VStack{
                
                Text("Nutrition Guide")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                NavigationLink("Protien Foods"){
                    ProteinFoodsView()
                } .buttonStyle(.borderedProminent)
                
                NavigationLink("Daily Protien intake")
                {
                    DailyProteinPlanView()
                    
                } // Intake ends
                .buttonStyle(.borderedProminent)
                
                NavigationLink("Hyderation Guide"){
                    HydrationGuideView()
                } // Hyderation ends
                .buttonStyle(.borderedProminent)
                
            } //Vstack ends
        } // navigation ends
    } // body ends
} // nutritionview ends

#Preview {
    NutritionView()
}
