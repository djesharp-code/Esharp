import SwiftUI

struct CrossfaderView: View {
    @Binding var value: Double

    var body: some View {
        VStack(spacing: 6) {
            Text("XFADE").font(.caption).bold()
            Slider(value: $value, in: -1...1)
                .padding(.horizontal, 8)
            HStack {
                Text("A").font(.caption2)
                Spacer()
                Text("B").font(.caption2)
            }
            .padding(.horizontal, 12)
        }
    }
}
