import SwiftUI


struct ProfileView: View {
    @ObservedObject var appViewModel: AppViewModel
    @ObservedObject var authViewModel: AuthViewModel
    var body: some View {
        ZStack {
            AppBackground()

            ScrollView {
                VStack(spacing: 18) {
                    ProfileAvatarView(
                        image: appViewModel.profile?.profileImage,
                        imageURL: URL(string: appViewModel.profile?.profileImageURL ?? ""),
                        size: 112
                    )

                    VStack(spacing: 5) {
                        Text(appViewModel.profile?.username ?? "Creator")
                            .font(.title3.bold())
                            .foregroundStyle(AppTheme.ink)
                        Text("\(appViewModel.profile?.favoriteGenre ?? "Pop") creator")
                            .foregroundStyle(AppTheme.muted)
                        Text("12 uploads")
                            .font(.caption)
                            .foregroundStyle(AppTheme.muted)
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        ProfileInfoRow(icon: "star.fill", title: "Favorite artist", value: appViewModel.profile?.favoriteArtist ?? "Not set")
                        ProfileInfoRow(icon: "music.note.list", title: "Genre", value: appViewModel.profile?.favoriteGenre ?? "Not set")
                        ProfileInfoRow(icon: "person.2.fill", title: "Plays", value: appViewModel.profile?.instruments.joined(separator: ", ") ?? "Not set")
                    }
                    .padding()
                    .background(.white, in: RoundedRectangle(cornerRadius: 8))
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(AppTheme.line)
                    }

                    if let profile = appViewModel.profile {
                        NavigationLink {
                            ProfileSetupView(
                                appViewModel: appViewModel,
                                authViewModel: authViewModel,
                                profile: profile
                            )
                        } label: {
                            Label("Edit profile", systemImage: "pencil")
                        }
                        .buttonStyle(SecondaryButtonStyle())
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Recent Uploads")
                            .font(.headline)

                        ForEach(ProjectPost.samples.prefix(2)) { project in
                            ProjectMiniRow(project: project)
                        }
                    }
                    .padding()
                    .background(.white, in: RoundedRectangle(cornerRadius: 8))
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(AppTheme.line)
                    }

                    Button(role: .destructive) {
                        authViewModel.signOut()
                        appViewModel.signOut()
                    } label: {
                        Label("Sign out", systemImage: "rectangle.portrait.and.arrow.right")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding()
            }
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
    }
}
