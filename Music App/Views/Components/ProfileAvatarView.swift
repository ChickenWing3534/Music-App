import SwiftUI
import UIKit

struct ProfileAvatarView: View {
    let image: UIImage?
    let imageURL: URL?
    let size: CGFloat

    init(image: UIImage?, imageURL: URL? = nil, size: CGFloat) {
        self.image = image
        self.imageURL = imageURL
        self.size = size
    }

    var body: some View {
        Group {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else if let imageURL {
                AsyncImage(url: imageURL) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    default:
                        placeholder
                    }
                }
            } else {
                placeholder
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
        .overlay {
            Circle()
                .stroke(.white, lineWidth: 2)
        }
        .accessibilityLabel("Profile photo")
    }

    private var placeholder: some View {
        Image(systemName: "person.crop.circle.fill")
            .resizable()
            .scaledToFit()
            .padding(size * 0.16)
            .foregroundStyle(.gray.opacity(0.65))
            .background(.gray.opacity(0.18))
    }
}
