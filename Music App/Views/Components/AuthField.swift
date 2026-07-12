import SwiftUI
import UIKit

struct AuthField: View {
    let title: String
    let icon: String
    let placeholder: String
    @Binding var text: String
    let keyboardType: UIKeyboardType

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(AppTheme.blurple)
                .frame(width: 22)

            TextField(placeholder, text: $text)
                .keyboardType(keyboardType)
                .textContentType(textContentType)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
        }
        .padding()
        .background(AppTheme.softPanel, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(AppTheme.line)
        }
        .accessibilityLabel(title)
    }

    private var textContentType: UITextContentType? {
        switch title {
        case "Email":
            .emailAddress
        case "Phone":
            .telephoneNumber
        case "Username":
            .username
        default:
            nil
        }
    }
}
