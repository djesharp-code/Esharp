import AVFoundation
import Combine

final class AudioPlayer: ObservableObject {
    private let engine: AVAudioEngine
    private let playerNode = AVAudioPlayerNode()
    private let pitchUnit = AVAudioUnitTimePitch()
    private let eq = AVAudioUnitEQ(numberOfBands: 3)

    private var audioFile: AVAudioFile?

    @Published var isPlaying = false
    @Published var duration: TimeInterval = 0

    init(engine: AVAudioEngine) {
        self.engine = engine
        configureEQBands()
        attachNodes()
    }

    private func configureEQBands() {
        let bass = eq.bands[0]
        bass.filterType = .lowShelf
        bass.frequency = 100
        bass.gain = 0
        bass.bypass = false

        let mid = eq.bands[1]
        mid.filterType = .parametric
        mid.frequency = 1000
        mid.bandwidth = 1.0
        mid.gain = 0
        mid.bypass = false

        let treble = eq.bands[2]
        treble.filterType = .highShelf
        treble.frequency = 10000
        treble.gain = 0
        treble.bypass = false
    }

    private func attachNodes() {
        engine.attach(playerNode)
        engine.attach(pitchUnit)
        engine.attach(eq)
        engine.connect(playerNode, to: pitchUnit, format: nil)
        engine.connect(pitchUnit, to: eq, format: nil)
        engine.connect(eq, to: engine.mainMixerNode, format: nil)
    }

    func load(url: URL) throws {
        let file = try AVAudioFile(forReading: url)
        self.audioFile = file
        self.duration = Double(file.length) / file.processingFormat.sampleRate
        playerNode.stop()
        playerNode.scheduleFile(file, at: nil)
        isPlaying = false
    }

    func play() {
        guard audioFile != nil else { return }
        if !engine.isRunning {
            try? engine.start()
        }
        playerNode.play()
        isPlaying = true
    }

    func pause() {
        playerNode.pause()
        isPlaying = false
    }

    func setVolume(_ value: Float) {
        playerNode.volume = max(0, min(1, value))
    }

    func setPitch(_ value: Float) {
        // -1.0 ... 1.0 maps to ±8% rate (standard DJ pitch range).
        pitchUnit.rate = 1.0 + 0.08 * max(-1, min(1, value))
    }

    func setBass(_ gain: Float)   { eq.bands[0].gain = max(-24, min(24, gain)) }
    func setMid(_ gain: Float)    { eq.bands[1].gain = max(-24, min(24, gain)) }
    func setTreble(_ gain: Float) { eq.bands[2].gain = max(-24, min(24, gain)) }
}
