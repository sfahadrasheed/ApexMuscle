import SwiftUI
import FirebaseAuth

struct LoginView: View {
    
    var onLoginSuccess: () -> Void
    
    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage = ""
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                Spacer()
                
                Image(systemName: "figure.strengthtraining.traditional")
                    .font(.system(size: 70))
                    .foregroundStyle(.red)
                
                Text("ApexMuscle")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Login to your account")
                    .foregroundStyle(.secondary)
                
                TextField("Email", text: $email)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                
                SecureField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)
                
                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundStyle(.red)
                        .font(.subheadline)
                        .multilineTextAlignment(.center)
                }
                
                Button {
                    loginUser()
                } label: {
                    Text("Login")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
                
                NavigationLink("Create Account") {
                    CreateAccountView()
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("Login")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    func loginUser() {
        
        errorMessage = ""
        
        if email.isEmpty || password.isEmpty {
            errorMessage = "Please enter your email and password."
            return
        }
        
        Auth.auth().signIn(
            withEmail: email,
            password: password
        ) { result, error in
            
            if let error = error {
                errorMessage = error.localizedDescription
                return
            }
            
            print("Login successful!")
            
            onLoginSuccess()
        }
    }
}

#Preview {
    LoginView {
        print("Preview login successful")
    }
}
