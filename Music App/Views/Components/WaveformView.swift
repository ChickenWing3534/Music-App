import SwiftUI

struct WaveformView: View {
    let values: [Double]
    let tint: Color

    var body: some View {
        GeometryReader { proxy in
            let width = proxy.size.width / CGFloat(values.count)

            HStack(alignment: .center, spacing: 2) {
                ForEach(values.indices, id: \.self) { index in
                    RoundedRectangle(cornerRadius: 2)
                        .fill(tint.gradient)
                        .frame(width: max(2, width - 2), height: max(5, proxy.size.height * values[index]))
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .accessibilityLabel("Audio waveform")
    }
}

