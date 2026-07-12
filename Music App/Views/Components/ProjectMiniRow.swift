import SwiftUI

struct ProjectMiniRow: View {
    let project: ProjectPost

    var body: some View {
        VStack(alignment: .leading, spacing: 7) {
            RoundedRectangle(cornerRadius: 8)
                .fill(project.tint.opacity(0.18))
                .frame(height: 68)
                .overlay {
                    WaveformView(values: project.waveform, tint: project.tint)
                        .padding(.horizontal, 16)
                        .frame(height: 34)
                }

            Text(project.title)
                .font(.caption.bold())
            Text("#\(project.genre) #\(project.skill)")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}

