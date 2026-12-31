import SwiftUI

// =====================================================
// MARK: - MODEL
// =====================================================

struct User {
    var name: String
    var email: String
    var password: String
}


// =====================================================
// MARK: - LOGIN VIEWMODEL
// =====================================================

class LoginViewModel: ObservableObject {

    @Published var email: String = ""
    @Published var password: String = ""
    @Published var message: String = ""

    // Login button functionality
    func login() {

        if email.isEmpty {
            message = "Please enter email"
            return
        }

        if password.isEmpty {
            message = "Please enter password"
            return
        }

        // Later we can call Login API here
        message = "Login successful"
    }
}


// =====================================================
// MARK: - REGISTER VIEWMODEL
// =====================================================

class RegisterViewModel: ObservableObject {

    @Published var name: String = ""
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var message: String = ""

    // Register button functionality
    func register() {

        if name.isEmpty {
            message = "Please enter name"
            return
        }

        if email.isEmpty {
            message = "Please enter email"
            return
        }

        if password.isEmpty {
            message = "Please enter password"
            return
        }

        // Later we can call Registration API here
        message = "Registration successful"
    }
}


// =====================================================
// MARK: - LOGIN VIEW
// =====================================================

struct LoginView: View {

    @StateObject private var viewModel = LoginViewModel()

    var body: some View {

        NavigationStack {

            VStack(spacing: 20) {

                Text("Login")
                    .font(.largeTitle)
                    .bold()


                // Email TextField
                TextField(
                    "Enter Email",
                    text: $viewModel.email
                )
                .textFieldStyle(.roundedBorder)


                // Password TextField
                SecureField(
                    "Enter Password",
                    text: $viewModel.password
                )
                .textFieldStyle(.roundedBorder)


                // SIGN IN BUTTON
                Button("Sign In") {

                    // Button clicking functionality
                    viewModel.login()
                }
                .buttonStyle(.borderedProminent)


                // Display login result
                Text(viewModel.message)


                // REGISTER NAVIGATION
                NavigationLink {

                    RegisterView()

                } label: {

                    Text("Don't have an account? Register")
                }

            }
            .padding()
        }
    }
}


// =====================================================
// MARK: - REGISTER VIEW
// =====================================================

struct RegisterView: View {

    @StateObject private var viewModel = RegisterViewModel()

    var body: some View {

        VStack(spacing: 20) {

            Text("Create Account")
                .font(.largeTitle)
                .bold()


            TextField(
                "Enter Name",
                text: $viewModel.name
            )
            .textFieldStyle(.roundedBorder)


            TextField(
                "Enter Email",
                text: $viewModel.email
            )
            .textFieldStyle(.roundedBorder)


            SecureField(
                "Enter Password",
                text: $viewModel.password
            )
            .textFieldStyle(.roundedBorder)


            // REGISTER BUTTON
            Button("Register") {

                // Button clicking functionality
                viewModel.register()
            }
            .buttonStyle(.borderedProminent)


            Text(viewModel.message)

        }
        .padding()
        .navigationTitle("Register")
    }
}
