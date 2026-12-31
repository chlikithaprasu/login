//
//  LoginViewModel.swift
//  loginPage
//
//  Created by Likitha Lakshmi Prasanna Chadaram (V) on 15/09/26.
//
import Combine
import SwiftUI
// MARK: - ViewModel
class LoginViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var isAuthenticated = false
    @Published var errorMessage: String?

    var username: String {
        let name = email.components(separatedBy: "@").first ?? email
        return name.capitalized
    }

    func login() {
        // 1. Check for empty fields
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Please enter both email and password."
            return
        }

        let isValidEmailFormat = email.contains("@") && email.contains(".")
        guard isValidEmailFormat else {
            errorMessage = "Please enter a valid email address."
            return
        }

        if isPasswordValid(password) {
            isAuthenticated = true
            errorMessage = nil
        } else {
            errorMessage = "Password must contain at least one uppercase letter, one number, and one special character."
        }
    }

    
    private func isPasswordValid(_ password: String) -> Bool {
        let hasUppercase = password.contains { $0.isUppercase }
        let hasNumber = password.contains { $0.isNumber }
        let specialCharacters = CharacterSet(charactersIn: "!@#$%^&*()_+-=[]{}|;:,.<>?")
        let hasSpecialCharacter = password.unicodeScalars.contains { specialCharacters.contains($0)
        }
        return hasUppercase && hasNumber && hasSpecialCharacter
    }
    func logout() {
        isAuthenticated = false
        email = ""
        password = ""
        errorMessage = nil
    }
}
