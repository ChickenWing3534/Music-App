import Foundation

final class NewProjectViewModel: ObservableObject {
    @Published var projectName = ""
    @Published var genre = "Pop"
    @Published var skillLevel = "Beginner"
    @Published var projectType = "Voice"

    let genres = ["Pop", "Hip-Hop", "R&B", "Rock", "Electronic", "Country", "Classical"]
    let skillLevels = ["Beginner", "Casual", "Intermediate", "Advanced"]
    let projectTypes = ["Voice", "Instrument", "Beat", "Hook"]
}

