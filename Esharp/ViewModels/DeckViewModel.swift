import Foundation
import Combine
import AVFoundation

@MainActor
final class DeckViewModel: ObservableObject {
    @Published var state = DeckState()
    @Published var waveform: [Float] = []

    let side: DeckSide
    private let player: AudioPlayer

    /// Multiplier applied by the crossfader on top of the user-set deck volume.
    var crossfaderGain: Float = 1.0 {
        didSet { applyOutputGain() }
    }

    init(side: DeckSide, player: AudioPlayer) {
        self.side = side
        self.player = player
        applyOutputGain()
    }

    func load(url: URL) {
        do {
            try player.load(url: url)
            let asset = AVURLAsset(url: url)
            let duration = CMTimeGetSeconds(asset.duration)
            state.track = Track(url: url, duration: duration)
            state.currentTime = 0
            state.isPlaying = false
            loadWaveform(url: url)
        } catch {
            print("Deck load failed: \(error)")
        }
    }

    private func loadWaveform(url: URL) {
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            let samples = (try? AudioAnalyzer.waveformSamples(from: url)) ?? []
            DispatchQueue.main.async {
                self?.waveform = samples
            }
        }
    }

    func togglePlay() {
        if state.isPlaying {
            player.pause()
            state.isPlaying = false
        } else {
            player.play()
            state.isPlaying = true
        }
    }

    func setVolume(_ value: Float) {
        state.volume = value
        applyOutputGain()
    }

    func setPitch(_ value: Float) {
        state.pitch = value
        player.setPitch(value)
    }

    func setBass(_ value: Float)   { state.bass = value;   player.setBass(value) }
    func setMid(_ value: Float)    { state.mid = value;    player.setMid(value) }
    func setTreble(_ value: Float) { state.treble = value; player.setTreble(value) }

    func setCue()      { state.cuePoint = state.currentTime }
    func jumpToCue()   { /* TODO: implement seek to cuePoint */ }

    private func applyOutputGain() {
        player.setVolume(state.volume * crossfaderGain)
    }
}
