import Foundation

enum DeckSide {
    case left
    case right
}

struct DeckState {
    var track: Track?
    var isPlaying: Bool = false
    var currentTime: TimeInterval = 0
    var volume: Float = 0.8
    var pitch: Float = 0.0
    var bass: Float = 0.0
    var mid: Float = 0.0
    var treble: Float = 0.0
    var cuePoint: TimeInterval = 0
}
