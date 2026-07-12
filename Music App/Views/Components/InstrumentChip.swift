import SwiftUI

struct InstrumentChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                Text(title)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .font(.subheadline.bold())
            .frame(maxWidth: .infinity, minHeight: 40)
            .foregroundStyle(isSelected ? .black : .primary)
            .background(isSelected ? Color.mint : Color.white, in: RoundedRectangle(cornerRadius: 8))
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(isSelected ? Color.mint : Color.gray.opacity(0.18))
            }
        }
        .buttonStyle(.plain)
    }
}

