import SwiftUI

struct RecommendationRow: View {
    let project: ProjectPost

    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(project.tint.opacity(0.18))
                .frame(width: 74, height: 58)
                .overlay {
                    Image(systemName: project.icon)
                        .foregroundStyle(project.tint)
                }

            VStack(alignment: .leading, spacing: 3) {
                Text(project.title)
                    .font(.subheadline.bold())
                Text("#\(project.genre) #\(project.skill)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Image(systemName: "plus.circle.fill")
                .foregroundStyle(.mint)
        }
        .padding(10)
        .background(.white, in: RoundedRectangle(cornerRadius: 8))
    }
}

