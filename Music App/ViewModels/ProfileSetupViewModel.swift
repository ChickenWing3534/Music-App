import Foundation
import PhotosUI
import SwiftUI
import UIKit

@MainActor
final class ProfileSetupViewModel: ObservableObject {
    @Published var username = ""
    @Published var favoriteArtist = ""
    @Published var favoriteGenre = "Pop"
    @Published var selectedInstruments: Set<String> = ["Vocal"]
    @Published var selectedPhoto: PhotosPickerItem?
    @Published var profileImage: UIImage?
    @Published var profileImageURL: String?
    @Published var profileImagePath: String?

    let genres = ["Pop", "Hip-Hop", "Rock", "Classical", "Jazz", "Metal", "Country", "Folk", "Blues", "EDM", "World", "Other"]
    let instruments = ["Vocal", "Guitar", "Bass", "Ukulele", "Piano", "Keyboard", "Drums", "Flute", "Trumpet", "Clarinet", "Saxophone", "Other"]

    init(profile: UserProfile? = nil) {
        guard let profile else {
            return
        }

        username = profile.username
        favoriteArtist = profile.favoriteArtist
        favoriteGenre = profile.favoriteGenre
        selectedInstruments = Set(profile.instruments)
        profileImageURL = profile.profileImageURL
        profileImagePath = profile.profileImagePath
    }

    var canFinish: Bool {
        !trimmedUsername.isEmpty
            && !trimmedFavoriteArtist.isEmpty
            && !selectedInstruments.isEmpty
    }

    func toggleInstrument(_ instrument: String) {
        if selectedInstruments.contains(instrument) {
            selectedInstruments.remove(instrument)
        } else {
            selectedInstruments.insert(instrument)
        }
    }

    func loadSelectedPhoto() async {
        guard let selectedPhoto,
              let data = try? await selectedPhoto.loadTransferable(type: Data.self),
              let image = UIImage(data: data) else {
            return
        }

        profileImage = image
    }

    func makeProfile() -> UserProfile? {
        guard canFinish else {
            return nil
        }

        return UserProfile(
            userID: nil,
            email: nil,
            username: trimmedUsername,
            favoriteArtist: trimmedFavoriteArtist,
            favoriteGenre: favoriteGenre,
            instruments: selectedInstruments.sorted(),
            profileImage: profileImage,
            profileImageURL: profileImageURL,
            profileImagePath: profileImagePath
        )
    }

    private var trimmedUsername: String {
        username.trimmingCharacters(in: .whitespaces)
    }

    private var trimmedFavoriteArtist: String {
        favoriteArtist.trimmingCharacters(in: .whitespaces)
    }
}
