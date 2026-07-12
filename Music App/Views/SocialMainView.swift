import SwiftUI

struct SocialMainView: View {
    @ObservedObject var appViewModel: AppViewModel
    @ObservedObject var authViewModel: AuthViewModel

    var body: some View {
        NavigationStack {
            HomeFeedView(appViewModel: appViewModel, authViewModel: authViewModel)
        }
        .tint(AppTheme.blurple)
    }
}
