import SwiftUI

struct SignUpView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @ObservedObject var viewModel: AuthViewModel
    @ObservedObject var appViewModel: AppViewModel

    var body: some View {
        ZStack {
            AppBackground()

            VStack(alignment: .leading, spacing: 18) {
                Text("Create Account")
                    .font(.system(.largeTitle, design: .rounded, weight: .black))
                    .foregroundStyle(AppTheme.ink)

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
                    textContentType: .newPassword
                )

                if let message = viewModel.authErrorMessage {
                    Text(message)
                        .font(.footnote)
                        .foregroundStyle(.red)
                }

                Button {
                    viewModel.signUp(email: email, password: password)
                } label: {
                    Label("Sign up", systemImage: "person.crop.circle.badge.plus")
                }
                .buttonStyle(PrimaryButtonStyle())
            }
            .padding(20)
            .background(.white, in: RoundedRectangle(cornerRadius: 8))
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(AppTheme.line)
            }
            .padding()
        }
        .navigationTitle("Sign up")
        .navigationBarTitleDisplayMode(.inline)
    }
}
