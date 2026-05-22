import SwiftUI

struct EQView: View {
    @Binding var bass: Float
    @Binding var mid: Float
    @Binding var treble: Float

    var body: some View {
        HStack(spacing: 16) {
            band(label: "HI",  value: $treble)
            band(label: "MID", value: $mid)
            band(label: "LO",  value: $bass)
        }
    }

    private func band(label: String, value: Binding<Float>) -> some View {
        VStack(spacing: 4) {
            Text(label).font(.caption2)
            Slider(value: Binding(
                get: { Double(value.wrappedValue) },
                set: { value.wrappedValue = Float($0) }
            ), in: -24...24)
            .rotationEffect(.degrees(-90))
            .frame(width: 90)
            .frame(width: 50, height: 90)
        }
    }
}
