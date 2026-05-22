import AVFoundation

final class AudioEngine {
    let engine = AVAudioEngine()
    let leftPlayer: AudioPlayer
    let rightPlayer: AudioPlayer

    init() {
        self.leftPlayer = AudioPlayer(engine: engine)
        self.rightPlayer = AudioPlayer(engine: engine)
        configureSession()
    }

    private func configureSession() {
        #if os(iOS)
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .default, options: [.mixWithOthers])
        try? session.setActive(true)
        #endif
    }

    func start() throws {
        guard !engine.isRunning else { return }
        try engine.start()
    }

    func setMasterVolume(_ value: Float) {
        engine.mainMixerNode.outputVolume = max(0, min(1, value))
    }
}
