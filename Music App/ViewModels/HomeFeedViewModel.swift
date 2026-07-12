import Foundation

final class HomeFeedViewModel: ObservableObject {
    @Published var searchText = ""

    let projects = ProjectPost.samples

    var filteredProjects: [ProjectPost] {
        projects.filter(matchesSearch)
    }

    private func matchesSearch(_ project: ProjectPost) -> Bool {
        searchText.isEmpty
            || project.title.localizedCaseInsensitiveContains(searchText)
            || project.genre.localizedCaseInsensitiveContains(searchText)
            || project.skill.localizedCaseInsensitiveContains(searchText)
    }
}

