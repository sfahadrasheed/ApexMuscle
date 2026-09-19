//
//  DailyProteinPlanView.swift
//  ApexMuscle
//
//  Created by Syed Fahad Rasheed on 2026-06-09.
//

import SwiftUI

struct DailyProteinPlanView: View {
    var body: some View {
            
            VStack(alignment: .leading, spacing: 20) {
                
                Text("Sample 160g Protein Plan")
                    .font(.title)
                
                Text("Breakfast")
                    .font(.headline)
                
                Text("• 4 Eggs")
                
                Text("Lunch")
                    .font(.headline)
                
                Text("• 200g Chicken Breast")
                
                Text("Dinner")
                    .font(.headline)
                
                Text("• Salmon")
                
                Text("Snack")
                    .font(.headline)
                
                Text("• Greek Yogurt")
                
                Text("Supplement")
                    .font(.headline)
                
                Text("• 1 Protein Shake")
                
            }
            .padding()
            .navigationTitle("Protein Plan")
        
    }
    
}

#Preview {
    DailyProteinPlanView()
}
