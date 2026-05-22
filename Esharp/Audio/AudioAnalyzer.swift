import AVFoundation

enum AudioAnalyzer {
    /// Downsamples an audio file into peak magnitudes per bucket for waveform rendering.
    static func waveformSamples(from url: URL, bucketCount: Int = 512) throws -> [Float] {
        let file = try AVAudioFile(forReading: url)
        let format = file.processingFormat
        let frameCount = AVAudioFrameCount(file.length)
        guard let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: frameCount) else {
            return []
        }
        try file.read(into: buffer)
        guard let channelData = buffer.floatChannelData else { return [] }

        let totalFrames = Int(buffer.frameLength)
        guard totalFrames > 0 else { return [] }
        let samplesPerBucket = max(1, totalFrames / bucketCount)
        let samples = channelData[0]

        var output: [Float] = []
        output.reserveCapacity(bucketCount)
        var idx = 0
        while idx + samplesPerBucket <= totalFrames && output.count < bucketCount {
            var peak: Float = 0
            for j in 0..<samplesPerBucket {
                let v = abs(samples[idx + j])
                if v > peak { peak = v }
            }
            output.append(peak)
            idx += samplesPerBucket
        }
        return output
    }
}
