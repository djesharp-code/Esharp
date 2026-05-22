import SwiftUI

struct ContentView: View {
    @StateObject private var mixer = MixerViewModel()

    var body: some View {
        HStack(spacing: 16) {
            DeckView(deck: mixer.leftDeck)
                .frame(maxWidth: .infinity)

            MasterPanel(
                masterVolume: Binding(
                    get: { mixer.state.masterVolume },
                    set: { mixer.setMasterVolume($0) }
                ),
                crossfader: Binding(
                    get: { mixer.state.crossfader },
                    set: { mixer.setCrossfader($0) }
                )
            )
            .frame(width: 140)

            DeckView(deck: mixer.rightDeck)
                .frame(maxWidth: .infinity)
        }
        .padding()
        .background(Color.black.ignoresSafeArea())
        .foregroundColor(.white)
    }
}

private struct MasterPanel: View {
    @Binding var masterVolume: Float
    @Binding var crossfader: Float

    var body: some View {
        VStack(spacing: 24) {
            VStack(spacing: 6) {
                Text("MASTER").font(.caption).bold()
                Slider(value: Binding(
                    get: { Double(masterVolume) },
                    set: { masterVolume = Float($0) }
                ), in: 0...1)
                .rotationEffect(.degrees(-90))
                .frame(width: 220)
                .frame(width: 80, height: 220)
            }

            CrossfaderView(value: Binding(
                get: { Double(crossfader) },
                set: { crossfader = Float($0) }
            ))
        }
        .padding(.vertical)
        .background(Color.white.opacity(0.05))
        .cornerRadius(12)
    }
}

#Preview {
    ContentView()
}
