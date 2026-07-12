import SwiftUI

struct StudioLibraryView: View {
    private let projects = ProjectPost.samples

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            AppBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    HStack(alignment: .center) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Studio")
                                .font(.system(.largeTitle, design: .rounded, weight: .black))
                                .foregroundStyle(AppTheme.ink)
                            Text("Recent songs and sketches")
                                .font(.subheadline)
                                .foregroundStyle(AppTheme.muted)
                        }

                        Spacer()
                    }

                    VStack(spacing: 12) {
                        ForEach(projects) { project in
                            NavigationLink {
                                NewProjectView(project: project, opensAsCollab: false)
                            } label: {
                                StudioProjectRow(project: project)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(18)
                .padding(.bottom, 70)
            }

            NavigationLink {
                NewProjectView()
            } label: {
                Image(systemName: "plus")
                    .font(.title2.bold())
                    .frame(width: 58, height: 58)
            }
            .buttonStyle(.plain)
            .foregroundStyle(.white)
            .background(AppTheme.blurple, in: Circle())
            .shadow(color: AppTheme.blurple.opacity(0.35), radius: 18, y: 10)
            .padding(18)
        }
        .navigationTitle("Studio")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct StudioProjectRow: View {
    let project: ProjectPost

    var body: some View {
        HStack(spacing: 14) {
            RoundedRectangle(cornerRadius: 8)
                .fill(project.tint.opacity(0.16))
                .frame(width: 82, height: 68)
                .overlay {
                    VStack(spacing: 6) {
                        Image(systemName: project.icon)
                            .font(.title3.bold())
                        WaveformView(values: project.waveform, tint: project.tint)
                            .frame(height: 22)
                            .padding(.horizontal, 8)
                    }
                    .foregroundStyle(project.tint)
                }

            VStack(alignment: .leading, spacing: 6) {
                Text(project.title)
                    .font(.headline)
                    .foregroundStyle(AppTheme.ink)
                    .lineLimit(1)
                Text("#\(project.genre) #\(project.skill)")
                    .font(.caption.bold())
                    .foregroundStyle(AppTheme.blurple)
                Text("Edited today")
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
        .shadow(color: .black.opacity(0.04), radius: 10, y: 5)
    }
}
