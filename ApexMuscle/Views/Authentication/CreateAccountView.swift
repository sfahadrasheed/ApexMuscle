//
//  CreateAccountView.swift
//  ApexMuscle
//
//  Created by Syed Fahad Rasheed on 2026-09-15.
//

import SwiftUI
import FirebaseAuth

struct CreateAccountView: View {
    
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var message = ""
    
    var body: some View {
        VStack(spacing: 20) {
            
            Spacer()
            
            Image(systemName: "person.badge.plus")
                .font(.system(size: 60))
                .foregroundStyle(.red)
            
            Text("Create Account")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Join ApexMuscle")
                .foregroundStyle(.secondary)
            
            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
            
            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)
            
            SecureField("Confirm Password", text: $confirmPassword)
                .textFieldStyle(.roundedBorder)
            
            if !message.isEmpty {
                Text(message)
                    .foregroundStyle(.red)
                    .font(.subheadline)
                    .multilineTextAlignment(.center)
            }
            
            Button {
                createAccount()
            } label: {
                Text("Create Account")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
            
            Spacer()
        }
        .padding()
        .navigationTitle("Create Account")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    func createAccount() {
        
        message = ""
        
        if email.isEmpty ||
            password.isEmpty ||
            confirmPassword.isEmpty {
            
            message = "Please fill in all fields."
            return
        }
        
        if password != confirmPassword {
            message = "Passwords do not match."
            return
        }
        
        if password.count < 6 {
            message = "Password must be at least 6 characters."
            return
        }
        
        Auth.auth().createUser(
            withEmail: email,
            password: password
        ) { result, error in
            
            if let error = error {
                message = error.localizedDescription
                return
            }
            
            message = "Account created successfully!"
        }
    }
}

#Preview {
    NavigationStack {
        CreateAccountView()
    }
}
