import SwiftUI

struct HomeFeedView: View {
    @ObservedObject var appViewModel: AppViewModel
    @ObservedObject var authViewModel: AuthViewModel
    @StateObject private var viewModel = HomeFeedViewModel()

    var body: some View {
        ZStack {
            AppBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    HStack(alignment: .top, spacing: 12) {
                        VStack(alignment: .leading, spacing: 3) {
                            Text("Home")
                                .font(.system(.largeTitle, design: .rounded, weight: .black))
                                .foregroundStyle(AppTheme.ink)
                            Text("Open collabs, loops, and ideas from the room.")
                                .font(.subheadline)
                                .foregroundStyle(AppTheme.muted)
                        }

                        Spacer()

                        NavigationLink {
                            ProfileView(appViewModel: appViewModel, authViewModel: authViewModel)
                        } label: {
                            VStack(spacing: 6) {
                                ProfileAvatarView(
                                    image: appViewModel.profile?.profileImage,
                                    imageURL: URL(string: appViewModel.profile?.profileImageURL ?? ""),
                                    size: 44
                                )
                                Text(appViewModel.profile?.username ?? "Creator")
                                    .font(.caption.bold())
                                    .foregroundStyle(AppTheme.ink)
                                    .lineLimit(1)
                                    .frame(width: 72)
                            }
                        }
                        .buttonStyle(.plain)
                    }

                    NavigationLink {
                        StudioLibraryView()
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: "music.note.list")
                                .font(.title3.bold())
                                .frame(width: 38, height: 38)
                                .foregroundStyle(.white)
                                .background(AppTheme.blurple, in: RoundedRectangle(cornerRadius: 8))

                            VStack(alignment: .leading, spacing: 3) {
                                Text("Studio")
                                    .font(.headline)
                                Text("Open your songs and start recording")
                                    .font(.caption)
                                    .foregroundStyle(AppTheme.muted)
                            }

                            Spacer()

                            Image(systemName: "chevron.right")
                                .font(.caption.bold())
                                .foregroundStyle(AppTheme.muted)
                        }
                        .padding(12)
                        .background(.white, in: RoundedRectangle(cornerRadius: 8))
                        .overlay {
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(AppTheme.line)
                        }
                    }
                    .buttonStyle(.plain)
                    .foregroundStyle(AppTheme.ink)

                    Spacer()
                        .frame(height: 92)

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Collab")
                            .font(.title2.bold())
                            .foregroundStyle(AppTheme.ink)
                        Text("Tap a post to open it in Studio.")
                            .font(.caption)
                            .foregroundStyle(AppTheme.muted)
                    }

                    SearchBar(text: $viewModel.searchText)

                    HStack(spacing: 10) {
                        FeedStat(title: "Rooms", value: "12", tint: AppTheme.blurple)
                        FeedStat(title: "Loops", value: "48", tint: AppTheme.mint)
                        FeedStat(title: "Online", value: "9", tint: AppTheme.sun)
                    }

                    LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 14) {
                        ForEach(viewModel.filteredProjects) { project in
                            NavigationLink {
                                NewProjectView(project: project, opensAsCollab: true)
                            } label: {
                                ProjectPostCard(project: project)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(18)
            }
        }
        .navigationTitle("Home")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct FeedStat: View {
    let title: String
    let value: String
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(value)
                .font(.title3.bold())
            Text(title)
                .font(.caption)
                .foregroundStyle(AppTheme.muted)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(tint.opacity(0.13), in: RoundedRectangle(cornerRadius: 8))
    }
}
