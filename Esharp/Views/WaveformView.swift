import SwiftUI

struct WaveformView: View {
    let samples: [Float]
    let progress: CGFloat

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Canvas { ctx, size in
                    guard !samples.isEmpty else { return }
                    let barWidth = size.width / CGFloat(samples.count)
                    let midY = size.height / 2
                    var path = Path()
                    for (i, sample) in samples.enumerated() {
                        let x = CGFloat(i) * barWidth + barWidth / 2
                        let h = CGFloat(sample) * size.height
                        path.move(to: CGPoint(x: x, y: midY - h / 2))
                        path.addLine(to: CGPoint(x: x, y: midY + h / 2))
                    }
                    ctx.stroke(path, with: .color(.cyan), lineWidth: max(1, barWidth * 0.8))
                }

                Rectangle()
                    .fill(Color.white.opacity(0.7))
                    .frame(width: 2)
                    .offset(x: max(0, min(geo.size.width, progress * geo.size.width)))

                if samples.isEmpty {
                    Text("No track loaded")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.4))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
        }
    }
}
