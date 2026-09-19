import SwiftUI

struct PaymentView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @State private var selectedPaymentMethod = "Credit / Debit Card"
    @State private var showPaymentSheet = false
    @State private var showPaymentConfirmed = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                
                // Background
                Color.gray.opacity(0.08)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    
                    Image(systemName: "lock.open.fill")
                        .font(.system(size: 60))
                        .foregroundStyle(.red)
                    
                    Text("ApexMuscle Premium")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Unlock Advanced Workouts")
                        .foregroundStyle(.secondary)
                    
                    Spacer()
                    
                    Button("Upgrade Now") {
                        showPaymentSheet = true
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.red)
                    .font(.headline)
                }
                .padding()
            }
            .navigationTitle("Premium Upgrade")
            
            // Payment Sheet
            .sheet(isPresented: $showPaymentSheet) {
                
                VStack(spacing: 20) {
                    
                    // Top of Payment Sheet
                    HStack {
                        
                        Image(systemName: "creditcard.fill")
                            .font(.title2)
                            .foregroundStyle(.red)
                        
                        Text("ApexMuscle Payment")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Spacer()
                        
                        Button {
                            showPaymentSheet = false
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .font(.title2)
                                .foregroundStyle(.secondary)
                        }
                    }
                    
                    Divider()
                    
                    // Payment Method
                    VStack(alignment: .leading, spacing: 10) {
                        
                        Text("Payment Method")
                            .font(.headline)
                        
                        Picker(
                            "Payment Method",
                            selection: $selectedPaymentMethod
                        ) {
                            
                            Text("Credit / Debit Card")
                                .tag("Credit / Debit Card")
                            
                            Text("Apple Pay")
                                .tag("Apple Pay")
                            
                            Text("PayPal")
                                .tag("PayPal")
                        }
                        .pickerStyle(.menu)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .clipShape(
                            RoundedRectangle(cornerRadius: 15)
                        )
                    }
                    
                    // Purchase Information
                    VStack(spacing: 12) {
                        
                        HStack {
                            Text("ApexMuscle Premium")
                            
                            Spacer()
                            
                            Text("$9.99")
                                .fontWeight(.bold)
                        }
                        
                        HStack {
                            Text("Payment Type")
                            
                            Spacer()
                            
                            Text("Demo Purchase")
                                .foregroundStyle(.secondary)
                        }
                        
                        Divider()
                        
                        HStack {
                            Text("Total")
                                .font(.headline)
                            
                            Spacer()
                            
                            Text("$9.99")
                                .font(.title2)
                                .fontWeight(.bold)
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .clipShape(
                        RoundedRectangle(cornerRadius: 20)
                    )
                    
                    Spacer()
                    
                    // Pay Button
                    Button {
                        
                        showPaymentSheet = false
                        showPaymentConfirmed = true
                        
                    } label: {
                        
                        Text("Pay $9.99")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.red)
                }
                .padding()
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
            }
            
            // Payment Confirmation Screen
            .fullScreenCover(isPresented: $showPaymentConfirmed) {
                
                NavigationStack {
                    PaymentConfirmationView()
                }
            }
        }
    }
}

#Preview {
    PaymentView()
}
