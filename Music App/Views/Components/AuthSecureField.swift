import SwiftUI
import UIKit

struct AuthSecureField: View {
    let placeholder: String
    let icon: String
    @Binding var text: String
    let textContentType: UITextContentType

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(AppTheme.blurple)
                .frame(width: 22)

            SecureField(placeholder, text: $text)
                .textContentType(textContentType)
        }
        .padding()
        .background(AppTheme.softPanel, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(AppTheme.line)
        }
        .accessibilityLabel(placeholder)
    }
}
