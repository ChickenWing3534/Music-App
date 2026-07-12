import SwiftUI

struct SignInView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @ObservedObject var viewModel: AuthViewModel
    @ObservedObject var appViewModel: AppViewModel

    var body: some View {
        NavigationStack {
            ZStack {
                AppBackground()

                HStack(spacing: 0) {
                    MiniServerRail()

                    ScrollView {
                        VStack(alignment: .leading, spacing: 22) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("SongCollab")
                                    .font(.system(size: 36, weight: .black, design: .rounded))
                                    .foregroundStyle(AppTheme.ink)
                                Text("Find players, share sketches, finish tracks together.")
                                    .font(.subheadline)
                                    .foregroundStyle(AppTheme.muted)
                            }

                            VStack(alignment: .leading, spacing: 14) {
                                Text("Welcome back")
                                    .font(.title2.bold())

                                AuthField(
                                    title: "Email",
                                    icon: "envelope.fill",
                                    placeholder: "Email",
                                    text: $email,
                                    keyboardType: .emailAddress
                                )

                                AuthSecureField(
                                    placeholder: "Password",
                                    icon: "lock.fill",
                                    text: $password,
                                    textContentType: .password
                                )

                                if let message = viewModel.authErrorMessage {
                                    Text(message)
                                        .font(.footnote)
                                        .foregroundStyle(.red)
                                }

                                Button {
                                    viewModel.signIn(email: email, password: password)
                                } label: {
                                    Label("Sign in", systemImage: "arrow.right.circle.fill")
                                }
                                .buttonStyle(PrimaryButtonStyle())

                                HStack {
                                    NavigationLink(destination: SignUpView(viewModel: viewModel, appViewModel: appViewModel)) {
                                        Text("Create Account")
                                            .font(.subheadline.bold())
                                    }

                                    Spacer()

                                    NavigationLink(destination: ResetPasswordView(viewModel: viewModel)) {
                                        Text("Password Reset")
                                            .font(.subheadline.bold())
                                    }
                                }
                                .foregroundStyle(AppTheme.blurple)
                            }
                            .padding(20)
                            .background(.white, in: RoundedRectangle(cornerRadius: 8))
                            .overlay {
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(AppTheme.line)
                            }
                            .shadow(color: .black.opacity(0.08), radius: 18, y: 10)

                            HStack(spacing: 10) {
                                StatusPill(icon: "waveform", title: "Live collabs", tint: AppTheme.mint)
                                StatusPill(icon: "music.note", title: "Fresh loops", tint: AppTheme.sun)
                            }
                        }
                        .padding(20)
                    }
                }
            }
        }
    }
}

private struct MiniServerRail: View {
    private let icons = ["waveform.circle.fill", "music.mic.circle.fill", "person.2.fill", "sparkles"]

    var body: some View {
        VStack(spacing: 14) {
            ForEach(icons, id: \.self) { icon in
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundStyle(icon == icons.first ? .white : AppTheme.blurple)
                    .frame(width: 48, height: 48)
                    .background(icon == icons.first ? AppTheme.blurple : .white, in: RoundedRectangle(cornerRadius: 8))
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(AppTheme.line)
                    }
            }

            Spacer()
        }
        .padding(.vertical, 20)
        .frame(width: 76)
        .background(AppTheme.sidebar)
    }
}

private struct StatusPill: View {
    let icon: String
    let title: String
    let tint: Color

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
            Text(title)
                .lineLimit(1)
        }
        .font(.caption.bold())
        .foregroundStyle(AppTheme.ink)
        .padding(.horizontal, 12)
        .frame(height: 34)
        .background(tint.opacity(0.18), in: RoundedRectangle(cornerRadius: 8))
    }
}
