import SwiftUI
import UniformTypeIdentifiers

struct NewProjectView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel = NewProjectViewModel()
    @StateObject private var audioRecorder = AudioRecorderViewModel()
    @State private var isShowingAudioImporter = false
    @State private var selectedAudioName: String?
    private let project: ProjectPost?
    private let opensAsCollab: Bool

    init(project: ProjectPost? = nil, opensAsCollab: Bool = false) {
        self.project = project
        self.opensAsCollab = opensAsCollab
    }

    var body: some View {
        ZStack {
            AppBackground()

            VStack(spacing: 0) {
                StudioTransportBar(
                    title: studioTitle,
                    subtitle: studioSubtitle,
                    isRecording: audioRecorder.isRecording,
                    backAction: { dismiss() },
                    recordAction: toggleRecording
                )

                HStack(spacing: 0) {
                    StudioTrackList(project: project)

                    StudioTimeline(
                        project: project,
                        selectedAudioName: selectedAudioName ?? audioRecorder.recordingName,
                        isRecording: audioRecorder.isRecording,
                        recordAction: toggleRecording,
                        importAction: { isShowingAudioImporter = true }
                    )
                }
                .frame(maxHeight: .infinity)

                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Project settings")
                            .font(.headline)
                            .foregroundStyle(AppTheme.ink)
                        Spacer()
                        Button(action: toggleRecording) {
                            Label(primaryActionTitle, systemImage: primaryActionIcon)
                        }
                        .buttonStyle(PrimaryButtonStyle())
                        .frame(width: 150)
                    }

                    if let statusText {
                        Label(statusText, systemImage: audioRecorder.isRecording ? "record.circle.fill" : "waveform")
                            .font(.caption.bold())
                            .foregroundStyle(audioRecorder.isRecording ? AppTheme.coral : AppTheme.blurple)
                            .padding(.horizontal, 10)
                            .frame(height: 30)
                            .background((audioRecorder.isRecording ? AppTheme.coral : AppTheme.blurple).opacity(0.12), in: RoundedRectangle(cornerRadius: 8))
                    }

                    AuthField(
                        title: "Project name",
                        icon: "music.note",
                        placeholder: "Enter Project name",
                        text: $viewModel.projectName,
                        keyboardType: .default
                    )

                    HStack(spacing: 10) {
                        FormMenu(title: "Genre", value: "#\(viewModel.genre)", options: viewModel.genres, selection: $viewModel.genre)
                        FormMenu(title: "Skill level", value: "#\(viewModel.skillLevel)", options: viewModel.skillLevels, selection: $viewModel.skillLevel)
                    }

                    FormMenu(title: "Track type", value: viewModel.projectType, options: viewModel.projectTypes, selection: $viewModel.projectType)
                }
                .padding(14)
                .background(.white)
                .overlay(alignment: .top) {
                    Rectangle()
                        .fill(AppTheme.line)
                        .frame(height: 1)
                }
            }
        }
        .navigationTitle(opensAsCollab ? "Collab" : "Studio")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            guard let project else {
                return
            }

            viewModel.projectName = project.title
            viewModel.genre = project.genre
            viewModel.skillLevel = project.skill
        }
        .fileImporter(isPresented: $isShowingAudioImporter, allowedContentTypes: [.audio], allowsMultipleSelection: false) { result in
            switch result {
            case .success(let urls):
                selectedAudioName = urls.first?.lastPathComponent
            case .failure(let error):
                audioRecorder.errorMessage = error.localizedDescription
            }
        }
    }

    private var studioTitle: String {
        project?.title ?? "New Project"
    }

    private var studioSubtitle: String {
        if let project, opensAsCollab {
            return "Collab with \(project.creator)"
        }

        if project != nil {
            return "Continue editing"
        }

        return "Record a new idea"
    }

    private var primaryActionTitle: String {
        if audioRecorder.isRecording {
            return "Stop"
        }

        if opensAsCollab {
            return "Join"
        }

        return "Record"
    }

    private var primaryActionIcon: String {
        if audioRecorder.isRecording {
            return "stop.circle.fill"
        }

        return opensAsCollab ? "person.2.wave.2.fill" : "record.circle.fill"
    }

    private var statusText: String? {
        if audioRecorder.isRecording {
            return "Recording..."
        }

        if let selectedAudioName {
            return "Imported \(selectedAudioName)"
        }

        if let recordingName = audioRecorder.recordingName {
            return "Recorded \(recordingName)"
        }

        if let errorMessage = audioRecorder.errorMessage {
            return errorMessage
        }

        return nil
    }

    private func toggleRecording() {
        audioRecorder.toggleRecording()
    }
}

private struct StudioTransportBar: View {
    let title: String
    let subtitle: String
    let isRecording: Bool
    let backAction: () -> Void
    let recordAction: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            StudioIconButton(systemName: "chevron.left", action: backAction)
            StudioIconButton(systemName: "play.fill")

            Button(action: recordAction) {
                Image(systemName: isRecording ? "stop.circle.fill" : "record.circle.fill")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundStyle(AppTheme.coral)
            }
            .buttonStyle(.plain)

            StudioDisplay()

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(AppTheme.ink)
                    .lineLimit(1)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(AppTheme.muted)
                    .lineLimit(1)
            }

            Spacer()

            StudioIconButton(systemName: "metronome")
            StudioIconButton(systemName: "slider.horizontal.3")
        }
        .padding(.horizontal, 14)
        .frame(height: 72)
        .background(.white.opacity(0.92))
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(AppTheme.line)
                .frame(height: 1)
        }
    }
}

private struct StudioDisplay: View {
    var body: some View {
        HStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 0) {
                Text("01.1")
                    .font(.system(size: 28, weight: .black, design: .rounded))
                Text("BAR")
                    .font(.caption2.bold())
                    .foregroundStyle(AppTheme.muted)
            }

            Divider()

            VStack(alignment: .leading, spacing: 0) {
                Text("118")
                    .font(.system(size: 24, weight: .black, design: .rounded))
                Text("TEMPO")
                    .font(.caption2.bold())
                    .foregroundStyle(AppTheme.muted)
            }

            Text("4/4\nCmaj")
                .font(.caption.bold())
                .multilineTextAlignment(.center)
                .foregroundStyle(AppTheme.ink)
        }
        .padding(.horizontal, 16)
        .frame(height: 54)
        .background(AppTheme.softPanel, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(AppTheme.line)
        }
    }
}

private struct StudioIconButton: View {
    let systemName: String
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.headline)
                .frame(width: 38, height: 38)
        }
        .buttonStyle(.plain)
        .foregroundStyle(AppTheme.ink)
        .background(AppTheme.softPanel, in: RoundedRectangle(cornerRadius: 8))
    }
}

private struct StudioTrackList: View {
    let project: ProjectPost?

    private var tracks: [(String, String, Color)] {
        [
            (project?.title ?? "Vocal idea", project?.icon ?? "mic.fill", project?.tint ?? AppTheme.coral),
            ("Piano chords", "pianokeys", AppTheme.mint),
            ("Guitar loop", "guitars", AppTheme.blurple),
            ("Beat sketch", "waveform", AppTheme.sun)
        ]
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Tracks")
                    .font(.headline)
                Spacer()
                Image(systemName: "plus")
            }
            .foregroundStyle(AppTheme.ink)
            .padding(.horizontal, 12)
            .padding(.top, 12)

            ForEach(tracks, id: \.0) { track in
                HStack(spacing: 10) {
                    Image(systemName: track.1)
                        .foregroundStyle(track.2)
                        .frame(width: 28, height: 28)
                        .background(track.2.opacity(0.15), in: RoundedRectangle(cornerRadius: 8))

                    VStack(alignment: .leading, spacing: 4) {
                        Text(track.0)
                            .font(.subheadline.bold())
                        HStack(spacing: 6) {
                            Circle().fill(AppTheme.mint).frame(width: 7, height: 7)
                            Text("ready")
                                .font(.caption)
                                .foregroundStyle(AppTheme.muted)
                        }
                    }

                    Spacer()
                }
                .padding(10)
                .background(.white, in: RoundedRectangle(cornerRadius: 8))
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(AppTheme.line)
                }
                .padding(.horizontal, 10)
            }

            Spacer()
        }
        .frame(width: 178)
        .background(AppTheme.sidebar)
        .overlay(alignment: .trailing) {
            Rectangle()
                .fill(AppTheme.line)
                .frame(width: 1)
        }
    }
}

private struct StudioTimeline: View {
    let project: ProjectPost?
    let selectedAudioName: String?
    let isRecording: Bool
    let recordAction: () -> Void
    let importAction: () -> Void

    private var lanes: [(Color, CGFloat, CGFloat)] {
        [
            (project?.tint ?? AppTheme.coral, 0.06, 0.48),
            (AppTheme.mint, 0.18, 0.62),
            (AppTheme.blurple, 0.34, 0.42),
            (AppTheme.sun, 0.52, 0.34)
        ]
    }

    var body: some View {
        GeometryReader { proxy in
            ZStack(alignment: .topLeading) {
                AppTheme.studioGrid

                TimelineGrid()

                ForEach(Array(lanes.enumerated()), id: \.offset) { index, lane in
                    AudioRegion(color: lane.0)
                        .frame(width: proxy.size.width * lane.2, height: 54)
                        .offset(x: proxy.size.width * lane.1, y: CGFloat(index) * 78 + 44)
                }

                Rectangle()
                    .fill(AppTheme.blurple)
                    .frame(width: 2)
                    .offset(x: proxy.size.width * 0.58)

                if let selectedAudioName {
                    TimelineSoundBadge(title: selectedAudioName, isRecording: isRecording)
                        .offset(x: 16, y: max(16, proxy.size.height - 76))
                }

                AddSoundMenu(
                    isRecording: isRecording,
                    recordAction: recordAction,
                    importAction: importAction
                )
                .offset(x: max(16, proxy.size.width - 76), y: max(16, proxy.size.height - 76))
            }
        }
    }
}

private struct AddSoundMenu: View {
    let isRecording: Bool
    let recordAction: () -> Void
    let importAction: () -> Void

    var body: some View {
        Menu {
            Button(action: recordAction) {
                Label(isRecording ? "Stop recording" : "Record audio", systemImage: isRecording ? "stop.circle.fill" : "record.circle.fill")
            }

            Button(action: importAction) {
                Label("Import audio", systemImage: "square.and.arrow.down")
            }
        } label: {
            Image(systemName: "plus")
                .font(.title3.bold())
                .frame(width: 58, height: 58)
                .foregroundStyle(.white)
                .background(AppTheme.blurple, in: Circle())
                .shadow(color: AppTheme.blurple.opacity(0.35), radius: 18, y: 10)
        }
    }
}

private struct TimelineSoundBadge: View {
    let title: String
    let isRecording: Bool

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: isRecording ? "record.circle.fill" : "waveform")
            Text(title)
                .lineLimit(1)
        }
        .font(.caption.bold())
        .foregroundStyle(isRecording ? AppTheme.coral : AppTheme.ink)
        .padding(.horizontal, 12)
        .frame(height: 38)
        .background(.white, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(AppTheme.line)
        }
        .shadow(color: .black.opacity(0.06), radius: 8, y: 4)
    }
}

private struct TimelineGrid: View {
    var body: some View {
        GeometryReader { proxy in
            Path { path in
                let step = proxy.size.width / 8
                for index in 0...8 {
                    let x = CGFloat(index) * step
                    path.move(to: CGPoint(x: x, y: 0))
                    path.addLine(to: CGPoint(x: x, y: proxy.size.height))
                }

                for index in 0...8 {
                    let y = CGFloat(index) * 39
                    path.move(to: CGPoint(x: 0, y: y))
                    path.addLine(to: CGPoint(x: proxy.size.width, y: y))
                }
            }
            .stroke(Color.white.opacity(0.85), lineWidth: 1)
        }
    }
}

private struct AudioRegion: View {
    let color: Color

    var body: some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(color)
            .overlay {
                WaveformView(values: [0.2, 0.55, 0.3, 0.72, 0.44, 0.8, 0.25, 0.6, 0.36, 0.7, 0.42, 0.58], tint: .white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
            }
            .shadow(color: color.opacity(0.18), radius: 10, y: 4)
    }
}
