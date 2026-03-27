import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var email = ""
    @State private var password = ""
    @State private var isSignUp = false

    var body: some View {
        NavigationStack {
            ZStack {
                Color.deviioBackground
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 32) {
                        // Logo
                        VStack(spacing: 8) {
                            Image(systemName: "doc.text.fill")
                                .font(.system(size: 64))
                                .foregroundColor(.deviioBlue)

                            Text("Deviio")
                                .font(.system(size: 36, weight: .bold))
                                .foregroundColor(.deviioBlue)

                            Text("Gerez vos devis et factures")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding(.top, 60)

                        // Form
                        VStack(spacing: 16) {
                            TextField("Email", text: $email)
                                .textFieldStyle(.plain)
                                .padding()
                                .background(Color.deviioSurface)
                                .cornerRadius(DeviioTheme.cornerRadius)
                                .textInputAutocapitalization(.never)
                                .keyboardType(.emailAddress)
                                .autocorrectionDisabled()

                            SecureField("Mot de passe", text: $password)
                                .textFieldStyle(.plain)
                                .padding()
                                .background(Color.deviioSurface)
                                .cornerRadius(DeviioTheme.cornerRadius)

                            if let error = authViewModel.errorMessage {
                                Text(error)
                                    .font(.caption)
                                    .foregroundColor(error.contains("cree") ? .green : .red)
                                    .multilineTextAlignment(.center)
                            }

                            Button {
                                Task {
                                    if isSignUp {
                                        await authViewModel.signUp(email: email, password: password)
                                    } else {
                                        await authViewModel.signIn(email: email, password: password)
                                    }
                                }
                            } label: {
                                Group {
                                    if authViewModel.isLoading {
                                        ProgressView()
                                            .tint(.white)
                                    } else {
                                        Text(isSignUp ? "Creer un compte" : "Se connecter")
                                            .fontWeight(.semibold)
                                    }
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.deviioBlue)
                                .foregroundColor(.white)
                                .cornerRadius(DeviioTheme.cornerRadius)
                            }
                            .disabled(email.isEmpty || password.isEmpty || authViewModel.isLoading)

                            Button {
                                isSignUp.toggle()
                                authViewModel.errorMessage = nil
                            } label: {
                                Text(isSignUp ? "Deja un compte ? Se connecter" : "Creer un compte")
                                    .font(.subheadline)
                                    .foregroundColor(.deviioBlue)
                            }
                        }
                        .padding(.horizontal, DeviioTheme.padding)
                    }
                    .padding()
                }
            }
        }
    }
}

#Preview {
    LoginView()
        .environmentObject(AuthViewModel())
}
