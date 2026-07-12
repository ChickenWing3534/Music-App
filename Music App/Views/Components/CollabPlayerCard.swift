import SwiftUI

struct CollabPlayerCard: View {
    let project: ProjectPost

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(.gray.opacity(0.18))
                .frame(height: 128)
                .overlay {
                    Image(systemName: "play.fill")
                        .font(.system(size: 36))
                        .foregroundStyle(.secondary)
                }

            Text(project.title)
                .font(.headline)
            Text("#\(project.genre) #\(project.skill)")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Button {} label: {
                Image(systemName: "plus")
            }
            .buttonStyle(PrimaryButtonStyle())
        }
        .padding()
        .background(.white, in: RoundedRectangle(cornerRadius: 8))
    }
}

