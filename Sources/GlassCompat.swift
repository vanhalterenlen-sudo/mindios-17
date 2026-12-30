import SwiftUI

extension View {
    // Liquid Glass ab iOS 26, davor Milchglas
    @ViewBuilder func mindGlass(in shape: some Shape) -> some View {
        if #available(iOS 26.0, *) {
            glassEffect(.regular, in: shape)
        } else {
            background(.ultraThinMaterial, in: shape)
        }
    }
}
