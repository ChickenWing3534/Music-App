import SwiftUI

struct WelcomeView: View {
    @ObservedObject var appViewModel: AppViewModel

    var body: some View {
        ZStack {
            AppBackground()

            VStack(spacing: 18) {
                Spacer()

                VStack(spacing: 12) {
                    Image(systemName: "waveform.circle.fill")
                        .font(.system(size: 76))
                        .foregroundStyle(.mint)

                    Text("Welcome")
                        .font(.system(size: 42, weight: .bold, design: .rounded))

                    Text("Start a sound. Find collaborators. Finish a song.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 28)
                }

                Spacer()

                VStack(spacing: 12) {
                    Button {
                        appViewModel.showAuth()
                    } label: {
                        Text("Sign up")
                    }
                    .buttonStyle(PrimaryButtonStyle())

                    Button {
                        appViewModel.showAuth()
                    } label: {
                        Text("Log in")
                    }
                    .buttonStyle(SecondaryButtonStyle())
                }
                .padding(.horizontal)
                .padding(.bottom, 24)
            }
            .padding()
        }
    }
}

