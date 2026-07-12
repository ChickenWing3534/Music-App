import SwiftUI

struct CollabsView: View {
    var body: some View {
        ZStack {
            AppBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Collabs")
                            .font(.system(.largeTitle, design: .rounded, weight: .black))
                            .foregroundStyle(AppTheme.ink)
                        Text("Pick a sketch and jump into the session.")
                            .font(.subheadline)
                            .foregroundStyle(AppTheme.muted)
                    }

                    CollabPlayerCard(project: ProjectPost.samples[0])

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Recommended")
                            .font(.headline)

                        ForEach(ProjectPost.samples.dropFirst()) { project in
                            RecommendationRow(project: project)
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Collabs")
        .navigationBarTitleDisplayMode(.inline)
    }
}
