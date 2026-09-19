//
//  ProteinFoodsView.swift
//  ApexMuscle
//
//  Created by Syed Fahad Rasheed on 2026-06-09.
//

import SwiftUI

struct ProteinFoodsView: View {
    var body: some View {
        List{
            Text("🥚 Eggs - 6g Protein")
            Text("🍗 Chicken Breast - 31g Protein")
            Text("🐟 Salmon - 25g Protein")
            Text("🥛 Greek Yogurt - 10g Protein")
            Text("🥤 Protein Shake - 25g Protein")
            Text("🫘 Beans - 9g Protein")
        }
        .navigationTitle("Protien Foods")
        
        Text("💡 Why Our Bodies Need Protein")
            .font(.title)
            .fontWeight(.bold)
            .padding()
        ScrollView{
            Group{
                Text("1. Growth and Repair ")
                    .font(.subheadline)
                Text("""
                     Cellular Repair: Your body uses protein to manufacture, maintain, and repair tissues.
                     
                     Muscle Building: It is crucial for building and maintaining lean muscle mass, especially after exercise or injury.

                     Hair, Skin, and Nails: Structural proteins like collagen, keratin, and elastin form the framework of your skin, hair, nails, and connective tissues.
                     """)
                .padding()
                Group {
                Text("⚖️ 2. Metabolic Support")
                        .font(.headline)
                Text("• Weight Management: Reduces hunger hormones, keeping you full longer.\n• Fluid Balance: Prevents fluid leaking into spaces around cells.\n• Energy: Provides 4 calories per gram if your body runs low on carbs/fats.")
                        .font(.subheadline)
                }
            }
        }
    }
}
#Preview {
    ProteinFoodsView()
}
