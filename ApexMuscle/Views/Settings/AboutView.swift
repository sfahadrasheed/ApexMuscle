import SwiftUI

struct AboutView: View {
    
    var body: some View {
        VStack(spacing: 20) {
            
            Image(systemName: "figure.strengthtraining.traditional")
                .font(.system(size: 70))
                .foregroundStyle(.red)
            
            Text("ApexMuscle")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Your personal fitness companion")
                .font(.title3)
                .foregroundStyle(.secondary)
            
            Text("ApexMuscle helps users track their fitness goals, calculate BMI, protein intake and calories, and access workout and nutrition information.")
                .multilineTextAlignment(.center)
                .padding()
            
            Text("Version 1.0")
                .font(.caption)
                .foregroundStyle(.secondary)
            
            Spacer()
        }
        .padding()
        .navigationTitle("About")
    }
}

#Preview {
    AboutView()
}
