//
//  AuthViewModel.swift
//  BookSearch
//
//  Created by rahul v on 11/19/26.
//

import Foundation
import Combine
import FirebaseAuth

class AuthViewModel : ObservableObject {
    
//    handles ingestion of credentials
//    sends credentials to firebase
//    manages user session
    
    @Published var isLoggedIn : Bool = false
    @Published var errMsg : String = ""
    @Published var currentUserId : String? = nil
    
//    checks if firebase already has a cached session on the device
    init() {
        let user = Auth.auth().currentUser
        self.currentUserId = user?.uid
        self.isLoggedIn = user != nil
    }
    
    func createUser (email: String, password: String, confPassword: String) {
        
       
      
        guard !email.isEmpty, !password.isEmpty else {
            errMsg = "Please enter an email and password"
            return
        }
        
        guard password == confPassword else {
            errMsg = "Passwords do not match"
            return
        }
        
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] authResult, error in
            if let error = error {
                self?.errMsg = error.localizedDescription
                return
            }
            DispatchQueue.main.async {
                self?.currentUserId = authResult?.user.uid
                self?.isLoggedIn = true
            }
        }
    }
    
    
    func loginUser (email: String, password: String) {
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] authResult, error in
            if let error = error {
                self?.errMsg = error.localizedDescription
                return
            }
            DispatchQueue.main.async {
                self?.currentUserId = authResult?.user.uid
                self?.isLoggedIn = true
            }
        }
    }
    
    
    func logout() {
        try? Auth.auth().signOut()
        self.isLoggedIn = false
    }
}
