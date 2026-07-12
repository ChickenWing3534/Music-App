enum ContactMethod: String, CaseIterable, Identifiable {
    case email
    case phone

    var id: String { rawValue }

    var title: String {
        switch self {
        case .email:
            "Email"
        case .phone:
            "Phone"
        }
    }
}

