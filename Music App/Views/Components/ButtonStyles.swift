import SwiftUI

struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .frame(maxWidth: .infinity)
            .frame(height: 46)
            .background(configuration.isPressed ? AppTheme.blurple.opacity(0.78) : AppTheme.blurple, in: RoundedRectangle(cornerRadius: 8))
            .foregroundStyle(.white)
            .shadow(color: AppTheme.blurple.opacity(configuration.isPressed ? 0.12 : 0.25), radius: 12, y: 6)
    }
}

struct SecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .frame(maxWidth: .infinity)
            .frame(height: 46)
            .background(configuration.isPressed ? AppTheme.softPanel : Color.white, in: RoundedRectangle(cornerRadius: 8))
            .foregroundStyle(AppTheme.ink)
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(AppTheme.line)
            }
    }
}
