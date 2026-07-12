import SwiftUI

struct ProjectPost: Identifiable {
    let id = UUID()
    let title: String
    let creator: String
    let genre: String
    let skill: String
    let icon: String
    let tint: Color
    let waveform: [Double]

    static let samples = [
        ProjectPost(
            title: "Soft hook needs drums",
            creator: "@mika",
            genre: "Pop",
            skill: "Beginner",
            icon: "mic.fill",
            tint: .mint,
            waveform: [0.22, 0.58, 0.34, 0.72, 0.44, 0.82, 0.31, 0.54, 0.76, 0.37]
        ),
        ProjectPost(
            title: "Pocket guitar loop",
            creator: "@kai",
            genre: "Hip-Hop",
            skill: "Casual",
            icon: "guitars",
            tint: .orange,
            waveform: [0.44, 0.35, 0.67, 0.3, 0.8, 0.48, 0.39, 0.71, 0.33, 0.62]
        ),
        ProjectPost(
            title: "Piano chorus starter",
            creator: "@ren",
            genre: "Classical",
            skill: "Advanced",
            icon: "pianokeys",
            tint: .blue,
            waveform: [0.31, 0.54, 0.76, 0.37, 0.68, 0.49, 0.88, 0.42, 0.61, 0.29]
        ),
        ProjectPost(
            title: "Need bass on EDM sketch",
            creator: "@sora",
            genre: "EDM",
            skill: "Casual",
            icon: "slider.horizontal.3",
            tint: .purple,
            waveform: [0.6, 0.25, 0.77, 0.35, 0.82, 0.3, 0.69, 0.45, 0.9, 0.28]
        )
    ]
}

