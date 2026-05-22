import Foundation

struct Track: Identifiable, Equatable {
    let id: UUID
    let url: URL
    let title: String
    let artist: String
    let duration: TimeInterval
    var bpm: Double?

    init(url: URL,
         title: String? = nil,
         artist: String = "Unknown",
         duration: TimeInterval,
         bpm: Double? = nil) {
        self.id = UUID()
        self.url = url
        self.title = title ?? url.deletingPathExtension().lastPathComponent
        self.artist = artist
        self.duration = duration
        self.bpm = bpm
    }
}
