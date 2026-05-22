import SwiftUI
import UniformTypeIdentifiers

struct DeckView: View {
    @ObservedObject var deck: DeckViewModel
    @State private var showingFilePicker = false

    var body: some View {
        VStack(spacing: 12) {
            header

            WaveformView(
                samples: deck.waveform,
                progress: progress
            )
            .frame(height: 80)
            .background(Color.white.opacity(0.06))
            .cornerRadius(8)

            transport

            EQView(
                bass: Binding(get: { deck.state.bass },   set: { deck.setBass($0) }),
                mid:  Binding(get: { deck.state.mid },    set: { deck.setMid($0) }),
                treble: Binding(get: { deck.state.treble }, set: { deck.setTreble($0) })
            )

            faders
        }
        .padding()
        .background(Color.white.opacity(0.04))
        .cornerRadius(12)
        .fileImporter(
            isPresented: $showingFilePicker,
            allowedContentTypes: [.audio, .mp3, .wav, .mpeg4Audio]
        ) { result in
            if case .success(let url) = result {
                let didAccess = url.startAccessingSecurityScopedResource()
                deck.load(url: url)
                if didAccess { url.stopAccessingSecurityScopedResource() }
            }
        }
    }

    private var header: some View {
        HStack {
            Text(deck.side == .left ? "DECK A" : "DECK B")
                .font(.headline)
            Spacer()
            if let track = deck.state.track {
                Text(track.title)
                    .lineLimit(1)
                    .truncationMode(.middle)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
            }
            Button {
                showingFilePicker = true
            } label: {
                Image(systemName: "folder")
            }
        }
    }

    private var transport: some View {
        HStack(spacing: 16) {
            Button {
                deck.togglePlay()
            } label: {
                Image(systemName: deck.state.isPlaying ? "pause.fill" : "play.fill")
                    .font(.title)
            }
            .buttonStyle(.borderedProminent)
            .disabled(deck.state.track == nil)

            Button("CUE") { deck.setCue() }
                .disabled(deck.state.track == nil)
            Button {
                deck.jumpToCue()
            } label: {
                Image(systemName: "backward.end.fill")
            }
            .disabled(deck.state.track == nil)
        }
    }

    private var faders: some View {
        HStack(spacing: 24) {
            VerticalFader(label: "VOL", range: 0...1, value: Binding(
                get: { deck.state.volume },
                set: { deck.setVolume($0) }
            ))
            VerticalFader(label: "PITCH", range: -1...1, value: Binding(
                get: { deck.state.pitch },
                set: { deck.setPitch($0) }
            ))
        }
    }

    private var progress: CGFloat {
        guard let track = deck.state.track, track.duration > 0 else { return 0 }
        return CGFloat(deck.state.currentTime / track.duration)
    }
}

private struct VerticalFader: View {
    let label: String
    let range: ClosedRange<Float>
    @Binding var value: Float

    var body: some View {
        VStack(spacing: 4) {
            Text(label).font(.caption2)
            Slider(value: Binding(
                get: { Double(value) },
                set: { value = Float($0) }
            ), in: Double(range.lowerBound)...Double(range.upperBound))
            .rotationEffect(.degrees(-90))
            .frame(width: 160)
            .frame(width: 60, height: 160)
        }
    }
}
