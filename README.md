# Esharp - iPad DJ Mixing App

A professional DJ mixing application for iPad built with SwiftUI and AVFoundation. Mix one song into another with precision control over audio levels, EQ, pitch, and more.

## Features

- **Dual Deck System**: Load and mix two songs simultaneously
- **Crossfader**: Smooth transitions between tracks
- **Volume Control**: Independent volume controls for each deck
- **EQ Controls**: Treble, mid, and bass adjustments per deck
- **Pitch/BPM Control**: Speed up or slow down tracks
- **Waveform Visualization**: Real-time visual feedback of audio playback
- **Cue Points**: Mark and jump to specific sections in tracks
- **Master Output**: Combined output level control

## Requirements

- iOS 16.0+ / iPadOS 16.0+
- Xcode 14.0+
- Swift 5.7+

## Architecture

- **Audio Engine**: AVFoundation for audio processing
- **UI Framework**: SwiftUI
- **State Management**: Combine framework

## Project Structure

```
Esharp/
├── Audio/
│   ├── AudioEngine.swift
│   ├── AudioPlayer.swift
│   └── AudioAnalyzer.swift
├── Models/
│   ├── Track.swift
│   ├── DeckState.swift
│   └── MixerState.swift
├── Views/
│   ├── ContentView.swift
│   ├── DeckView.swift
│   ├── CrossfaderView.swift
│   ├── EQView.swift
│   └── WaveformView.swift
├── ViewModels/
│   ├── DeckViewModel.swift
│   └── MixerViewModel.swift
└── App.swift
```

## Installation

1. Clone the repository:
```bash
git clone https://github.com/djesharp-code/Esharp.git
cd Esharp
```

2. Generate the Xcode project (requires [XcodeGen](https://github.com/yonaskolb/XcodeGen)):
```bash
brew install xcodegen
xcodegen generate
```

3. Open the project in Xcode:
```bash
open Esharp.xcodeproj
```

4. Build and run on an iPad simulator or device (iPadOS 16.0+).

## Usage

1. **Load Tracks**: Tap the file icon to select audio files for each deck
2. **Play/Pause**: Use the play controls to start/stop playback
3. **Crossfader**: Drag the crossfader slider to blend between decks
4. **Adjust EQ**: Use the EQ controls to shape the sound of each deck
5. **Pitch Control**: Adjust BPM/pitch to match tempos between tracks
6. **Volume**: Use the faders to control individual deck volumes and master output

## Audio Formats Supported

- MP3
- AAC
- WAV
- FLAC

## Development

### Building from Source

```bash
xcodebuild -scheme Esharp -configuration Release
```

### Running Tests

```bash
xcodebuild test -scheme Esharp
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Roadmap

- [ ] Scratch effects
- [ ] Loop functionality
- [ ] Recording capabilities
- [ ] Effects chain (reverb, delay, flanger)
- [ ] Hot cues
- [ ] Sync functionality
- [ ] Library management
- [ ] Playlist support

## Support

For issues, questions, or suggestions, please open an issue on GitHub.

---

**Esharp** - Professional DJ Mixing for iPad
