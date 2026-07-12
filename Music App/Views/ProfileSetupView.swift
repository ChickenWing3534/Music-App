import PhotosUI
import SwiftUI

struct ProfileSetupView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var appViewModel: AppViewModel
    @ObservedObject var authViewModel: AuthViewModel
    @StateObject private var viewModel: ProfileSetupViewModel

    private let isEditing: Bool
    @State private var didSubmit = false

    init(appViewModel: AppViewModel, authViewModel: AuthViewModel, profile: UserProfile? = nil) {
        self.appViewModel = appViewModel
        self.authViewModel = authViewModel
        self.isEditing = profile != nil
        _viewModel = StateObject(wrappedValue: ProfileSetupViewModel(profile: profile))
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AppBackground()

                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        Text(isEditing ? "Edit Profile" : "User settings")
                            .font(.system(.largeTitle, design: .rounded, weight: .bold))

                        VStack(spacing: 16) {
                            ProfileAvatarView(
                                image: viewModel.profileImage,
                                imageURL: URL(string: viewModel.profileImageURL ?? ""),
                                size: 108
                            )

                            PhotosPicker(selection: $viewModel.selectedPhoto, matching: .images) {
                                Label("Choose profile photo", systemImage: "photo.circle.fill")
                            }
                            .buttonStyle(SecondaryButtonStyle())

                            AuthField(
                                title: "Username",
                                icon: "at",
                                placeholder: "Username",
                                text: $viewModel.username,
                                keyboardType: .default
                            )

                            AuthField(
                                title: "Favorite artist",
                                icon: "star.fill",
                                placeholder: "Favorite artist",
                                text: $viewModel.favoriteArtist,
                                keyboardType: .default
                            )

                            Menu {
                                ForEach(viewModel.genres, id: \.self) { genre in
                                    Button(genre) {
                                        viewModel.favoriteGenre = genre
                                    }
                                }
                            } label: {
                                SettingMenuLabel(title: "Genre", value: "#\(viewModel.favoriteGenre)")
                            }

                            VStack(alignment: .leading, spacing: 10) {
                                Text("Instruments")
                                    .font(.headline)

                                LazyVGrid(columns: [GridItem(.adaptive(minimum: 96), spacing: 10)], spacing: 10) {
                                    ForEach(viewModel.instruments, id: \.self) { instrument in
                                        InstrumentChip(title: instrument, isSelected: viewModel.selectedInstruments.contains(instrument)) {
                                            viewModel.toggleInstrument(instrument)
                                        }
                                    }
                                }
                            }

                            Button {
                                guard let profile = viewModel.makeProfile() else {
                                    return
                                }

                                didSubmit = true
                                appViewModel.completeProfile(
                                    profile,
                                    userID: authViewModel.currentUserID,
                                    email: authViewModel.currentUserEmail
                                )
                            } label: {
                                Text(isEditing ? "Save" : "Continue")
                            }
                            .buttonStyle(PrimaryButtonStyle())
                            .disabled(!viewModel.canFinish || appViewModel.isLoadingProfile)
                            .opacity(viewModel.canFinish && !appViewModel.isLoadingProfile ? 1 : 0.5)

                            if let message = appViewModel.profileErrorMessage {
                                Text(message)
                                    .font(.footnote)
                                    .foregroundStyle(.red)
                            }
                        }
                        .padding(18)
                        .background(.white, in: RoundedRectangle(cornerRadius: 8))
                        .shadow(color: .black.opacity(0.06), radius: 12, y: 6)
                    }
                    .padding()
                }
            }
        }
        .task(id: viewModel.selectedPhoto) {
            await viewModel.loadSelectedPhoto()
        }
        .onChange(of: appViewModel.isLoadingProfile) { _, isLoading in
            guard isEditing,
                  didSubmit,
                  !isLoading,
                  appViewModel.profileErrorMessage == nil else {
                return
            }

            dismiss()
        }
    }
}
