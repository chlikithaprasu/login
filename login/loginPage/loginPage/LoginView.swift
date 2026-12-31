import SwiftUI
import Combine

struct LoginView: View {
    @StateObject private var viewModel = LoginViewModel()

    var body: some View {
        VStack(spacing: 20) {
            if viewModel.isAuthenticated {
                // Displays: "Welcome back User!"
                Text("Welcome back \(viewModel.username)!")
                    .font(.title)
                    .bold()

                Button("Log Out") {
                    viewModel.logout()
                }
                .buttonStyle(.borderedProminent)
            } else {
                Text("Sign In")
                    .font(.largeTitle)
                    .bold()

                TextField("Email", text: $viewModel.email)
                    .textFieldStyle(.roundedBorder)
                    .autocapitalization(.none)

                SecureField("Password", text: $viewModel.password)
                    .textFieldStyle(.roundedBorder)

                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.caption)
                }

                Button("Sign In") {
                    viewModel.login()
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .padding()
    }
}
