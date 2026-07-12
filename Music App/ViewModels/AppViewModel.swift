import Foundation
import FirebaseCore
import FirebaseFirestore
import FirebaseStorage
import UIKit

final class AppViewModel: ObservableObject {
    @Published var appStage = AppStage.welcome
    @Published var profile: UserProfile?
    @Published var isLoadingProfile = false
    @Published var profileErrorMessage: String?

    func showWelcome() {
        appStage = .welcome
    }

    func showAuth() {
        appStage = .auth
    }

    func showSetup() {
        appStage = .setup
    }

    func loadProfile(userID: String?) {
        guard let userID else {
            profile = nil
            profileErrorMessage = nil
            isLoadingProfile = false
            return
        }

        isLoadingProfile = true
        profileErrorMessage = nil

        Firestore.firestore()
            .collection("users")
            .document(userID)
            .getDocument { [weak self] snapshot, error in
                DispatchQueue.main.async {
                    self?.isLoadingProfile = false

                    if let error {
                        self?.profileErrorMessage = error.localizedDescription
                        return
                    }

                    guard let snapshot,
                          snapshot.exists,
                          let data = snapshot.data(),
                          let profile = UserProfile(id: snapshot.documentID, data: data) else {
                        self?.profile = nil
                        return
                    }

                    self?.profile = profile
                    self?.appStage = .main
                }
            }
    }

    func completeProfile(_ profile: UserProfile, userID: String?, email: String?) {
        guard let userID else {
            profileErrorMessage = "User is not signed in."
            return
        }

        isLoadingProfile = true
        profileErrorMessage = nil

        if let profileImage = profile.profileImage {
            uploadProfileImage(profileImage, userID: userID) { [weak self] result in
                switch result {
                case .success(let uploadedImage):
                    self?.saveProfile(
                        profile,
                        userID: userID,
                        email: email,
                        profileImageURL: uploadedImage.url,
                        profileImagePath: uploadedImage.path
                    )
                case .failure(let error):
                    DispatchQueue.main.async {
                        self?.isLoadingProfile = false
                        self?.profileErrorMessage = error.localizedDescription
                    }
                }
            }
        } else {
            saveProfile(
                profile,
                userID: userID,
                email: email,
                profileImageURL: profile.profileImageURL,
                profileImagePath: profile.profileImagePath
            )
        }
    }

    private func uploadProfileImage(_ image: UIImage, userID: String, completion: @escaping (Result<UploadedProfileImage, Error>) -> Void) {
        guard let imageData = image.jpegData(compressionQuality: 0.8) else {
            completion(.failure(ProfileImageUploadError.invalidImageData))
            return
        }

        let metadata = StorageMetadata()
        metadata.contentType = "image/jpeg"

        let imagePath = "profileImages/\(userID)/avatar.jpg"
        let imageReference = storageReference()
            .child(imagePath)

        imageReference.putData(imageData, metadata: metadata) { _, error in
            if let error {
                completion(.failure(error))
                return
            }

            self.fetchDownloadURL(for: imageReference, retriesRemaining: 3) { result in
                switch result {
                case .success(let url):
                    completion(.success(UploadedProfileImage(url: url.absoluteString, path: imagePath)))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
        }
    }

    private func fetchDownloadURL(for reference: StorageReference, retriesRemaining: Int, completion: @escaping (Result<URL, Error>) -> Void) {
        reference.downloadURL { url, error in
            if let url {
                completion(.success(url))
                return
            }

            if retriesRemaining > 0 {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                    self.fetchDownloadURL(for: reference, retriesRemaining: retriesRemaining - 1, completion: completion)
                }
                return
            }

            if let error {
                completion(.failure(error))
            } else {
                completion(.failure(ProfileImageUploadError.missingDownloadURL))
            }
        }
    }

    private func storageReference() -> StorageReference {
        if let bucket = FirebaseApp.app()?.options.storageBucket {
            return Storage.storage(url: "gs://\(bucket)").reference()
        }

        return Storage.storage().reference()
    }

    private func saveProfile(
        _ profile: UserProfile,
        userID: String,
        email: String?,
        profileImageURL: String?,
        profileImagePath: String?
    ) {
        var data = profile.firestoreData(
            email: email,
            profileImageURL: profileImageURL,
            profileImagePath: profileImagePath
        )
        data["updatedAt"] = FieldValue.serverTimestamp()

        Firestore.firestore()
            .collection("users")
            .document(userID)
            .setData(data, merge: true) { [weak self] error in
                DispatchQueue.main.async {
                    self?.isLoadingProfile = false

                    if let error {
                        self?.profileErrorMessage = error.localizedDescription
                        return
                    }

                    self?.profile = UserProfile(
                        userID: userID,
                        email: email,
                        username: profile.username,
                        favoriteArtist: profile.favoriteArtist,
                        favoriteGenre: profile.favoriteGenre,
                        instruments: profile.instruments,
                        profileImage: profile.profileImage,
                        profileImageURL: profileImageURL,
                        profileImagePath: profileImagePath
                    )
                    self?.appStage = .main
                }
            }
    }

    func signOut() {
        profile = nil
        profileErrorMessage = nil
        isLoadingProfile = false
        appStage = .welcome
    }
}

private struct UploadedProfileImage {
    let url: String
    let path: String
}

private enum ProfileImageUploadError: LocalizedError {
    case invalidImageData
    case missingDownloadURL

    var errorDescription: String? {
        switch self {
        case .invalidImageData:
            "Could not prepare the profile image."
        case .missingDownloadURL:
            "Could not get the profile image URL."
        }
    }
}
