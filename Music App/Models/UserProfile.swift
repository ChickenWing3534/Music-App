import UIKit

struct UserProfile {
    let userID: String?
    let email: String?
    let username: String
    let favoriteArtist: String
    let favoriteGenre: String
    let instruments: [String]
    let profileImage: UIImage?
    let profileImageURL: String?
    let profileImagePath: String?
}

extension UserProfile {
    init?(id: String, data: [String: Any]) {
        guard let username = data["username"] as? String,
              let favoriteArtist = data["favoriteArtist"] as? String,
              let favoriteGenre = data["favoriteGenre"] as? String else {
            return nil
        }

        self.userID = id
        self.email = data["email"] as? String
        self.username = username
        self.favoriteArtist = favoriteArtist
        self.favoriteGenre = favoriteGenre
        self.instruments = data["instruments"] as? [String] ?? []
        self.profileImage = nil
        self.profileImageURL = data["profileImageURL"] as? String
        self.profileImagePath = data["profileImagePath"] as? String
    }

    func firestoreData(email fallbackEmail: String?, profileImageURL: String?, profileImagePath: String?) -> [String: Any] {
        var data: [String: Any] = [
            "email": email ?? fallbackEmail ?? "",
            "username": username,
            "favoriteArtist": favoriteArtist,
            "favoriteGenre": favoriteGenre,
            "instruments": instruments
        ]

        if let profileImageURL {
            data["profileImageURL"] = profileImageURL
        }

        if let profileImagePath {
            data["profileImagePath"] = profileImagePath
        }

        return data
    }
}
