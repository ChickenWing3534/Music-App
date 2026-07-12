import SwiftUI

struct ProjectPostCard: View {
    let project: ProjectPost

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            RoundedRectangle(cornerRadius: 8)
                .fill(project.tint.opacity(0.16))
                .aspectRatio(1.08, contentMode: .fit)
                .overlay {
                    VStack(spacing: 8) {
                        Image(systemName: project.icon)
                            .font(.title2)
                        WaveformView(values: project.waveform, tint: project.tint)
                            .frame(height: 36)
                            .padding(.horizontal, 12)
                    }
                    .foregroundStyle(project.tint)
                }

            Text(project.title)
                .font(.subheadline.bold())
                .foregroundStyle(AppTheme.ink)
                .lineLimit(2)
                .minimumScaleFactor(0.8)

            HStack(spacing: 6) {
                Text("#\(project.genre)")
                Text("#\(project.skill)")
            }
            .font(.caption.bold())
            .foregroundStyle(AppTheme.blurple)

            HStack {
                Label(project.creator, systemImage: "person.crop.circle.fill")
                Spacer()
                Image(systemName: "play.circle.fill")
                    .foregroundStyle(project.tint)
            }
            .font(.caption)
            .foregroundStyle(AppTheme.muted)
        }
        .padding(10)
        .background(.white, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(AppTheme.line)
        }
        .shadow(color: .black.opacity(0.05), radius: 10, y: 5)
    }
}
