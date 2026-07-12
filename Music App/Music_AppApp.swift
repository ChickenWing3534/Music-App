import SwiftUI
import FirebaseCore


class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()

    return true
  }
}


@main
struct SwiftUiFirebaseApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @StateObject private var authViewModel = AuthViewModel()
    @StateObject var appViewModel = AppViewModel()


    var body: some Scene {
        WindowGroup {
            Group {
                if authViewModel.isAuthenticated {
                    if appViewModel.isLoadingProfile {
                        ProgressView()
                    } else if appViewModel.profile == nil {
                        ProfileSetupView(appViewModel: appViewModel, authViewModel: authViewModel)
                    } else {
                        SocialMainView(appViewModel: appViewModel, authViewModel: authViewModel)
                    }
                } else {
                    SignInView(viewModel: authViewModel, appViewModel: appViewModel)
                }
            }
            .task(id: authViewModel.currentUserID) {
                appViewModel.loadProfile(userID: authViewModel.currentUserID)
            }
        }
    }
}
