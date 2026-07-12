import AVFoundation
import Foundation

final class AudioRecorderViewModel: NSObject, ObservableObject, AVAudioRecorderDelegate {
    @Published var isRecording = false
    @Published var recordingName: String?
    @Published var errorMessage: String?

    private var recorder: AVAudioRecorder?

    func toggleRecording() {
        if isRecording {
            stopRecording()
        } else {
            startRecording()
        }
    }

    private func startRecording() {
        errorMessage = nil

        AVAudioApplication.requestRecordPermission { [weak self] isGranted in
            DispatchQueue.main.async {
                guard isGranted else {
                    self?.errorMessage = "Microphone access is needed to record."
                    return
                }

                self?.beginRecording()
            }
        }
    }

    private func beginRecording() {
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playAndRecord, mode: .default, options: [.defaultToSpeaker])
            try session.setActive(true)

            let url = recordingURL()
            let settings: [String: Any] = [
                AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
                AVSampleRateKey: 44_100,
                AVNumberOfChannelsKey: 1,
                AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
            ]

            let recorder = try AVAudioRecorder(url: url, settings: settings)
            recorder.delegate = self
            recorder.record()

            self.recorder = recorder
            recordingName = url.lastPathComponent
            isRecording = true
        } catch {
            errorMessage = error.localizedDescription
            isRecording = false
        }
    }

    private func stopRecording() {
        recorder?.stop()
        recorder = nil
        isRecording = false

        do {
            try AVAudioSession.sharedInstance().setActive(false)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func recordingURL() -> URL {
        let fileName = "recording-\(Int(Date().timeIntervalSince1970)).m4a"
        return FileManager.default.temporaryDirectory.appendingPathComponent(fileName)
    }
}
