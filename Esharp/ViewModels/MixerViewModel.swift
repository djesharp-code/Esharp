import Foundation
import Combine

@MainActor
final class MixerViewModel: ObservableObject {
    @Published var state = MixerState()
    let leftDeck: DeckViewModel
    let rightDeck: DeckViewModel

    private let audioEngine: AudioEngine

    init() {
        let engine = AudioEngine()
        self.audioEngine = engine
        self.leftDeck = DeckViewModel(side: .left, player: engine.leftPlayer)
        self.rightDeck = DeckViewModel(side: .right, player: engine.rightPlayer)
        try? engine.start()
        audioEngine.setMasterVolume(state.masterVolume)
        applyCrossfader()
    }

    func setCrossfader(_ value: Float) {
        state.crossfader = max(-1, min(1, value))
        applyCrossfader()
    }

    func setMasterVolume(_ value: Float) {
        state.masterVolume = max(0, min(1, value))
        audioEngine.setMasterVolume(state.masterVolume)
    }

    private func applyCrossfader() {
        let x = state.crossfader
        leftDeck.crossfaderGain  = max(0, 1 - max(0, x))
        rightDeck.crossfaderGain = max(0, 1 - max(0, -x))
    }
}
