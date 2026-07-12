enum AuthMode: String, CaseIterable, Identifiable {
    case signIn
    case createAccount

    var id: String { rawValue }

    var title: String {
        switch self {
        case .signIn:
            "Log in"
        case .createAccount:
            "Sign up"
        }
    }

    var primaryAction: String {
        switch self {
        case .signIn:
            "Log in"
        case .createAccount:
            "Sign up"
        }
    }
}

