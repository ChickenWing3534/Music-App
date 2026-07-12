import SwiftUI
import FirebaseAuth
import FirebaseFirestore

class AuthViewModel: ObservableObject {
    @Published var isAuthenticated = false
    @Published var currentUserID: String?
    @Published var currentUserEmail: String?
    @Published var authErrorMessage: String?

    init() {
        observeAuthChanges()
    }

    private func observeAuthChanges() {
        Auth.auth().addStateDidChangeListener { [weak self] _, user in
            DispatchQueue.main.async {
                self?.isAuthenticated = user != nil
                self?.currentUserID = user?.uid
                self?.currentUserEmail = user?.email
            }
        }
    }

    func signIn(email: String, password: String) {
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] result, error in
            DispatchQueue.main.async {
                if let error {
                    self?.authErrorMessage = error.localizedDescription
                    return
                }

                self?.authErrorMessage = nil
                self?.isAuthenticated = result != nil
                self?.currentUserID = result?.user.uid
                self?.currentUserEmail = result?.user.email
            }
        }
    }

    func signUp(email: String, password: String) {
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] result, error in
            DispatchQueue.main.async {
                if let error {
                    self?.authErrorMessage = error.localizedDescription
                    return
                }

                self?.authErrorMessage = nil
                self?.isAuthenticated = result != nil
                self?.currentUserID = result?.user.uid
                self?.currentUserEmail = result?.user.email

                if let user = result?.user {
                    self?.createUserDocumentIfNeeded(user: user)
                }
            }
        }
    }
    func resetPassword(email: String) {
        Auth.auth().sendPasswordReset(withEmail: email) { error in
            if let error = error {
                print("Error in sending password reset: \(error)")
            }
        }
    }
    func signOut() {
        do {
            try Auth.auth().signOut()
            isAuthenticated = false
            currentUserID = nil
            currentUserEmail = nil
        } catch let signOutError as NSError {
            print("Error signing out: %@", signOutError)
        }
    }

    private func createUserDocumentIfNeeded(user: FirebaseAuth.User) {
        let data: [String: Any] = [
            "email": user.email ?? "",
            "createdAt": FieldValue.serverTimestamp(),
            "updatedAt": FieldValue.serverTimestamp()
        ]

        Firestore.firestore()
            .collection("users")
            .document(user.uid)
            .setData(data, merge: true)
    }
}
