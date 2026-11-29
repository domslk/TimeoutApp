import SwiftUI


struct ChunkyButtonStyle: ButtonStyle {
    var color: Color = .white
    var edgeColor: Color = Color(hex: 0xb5b5b5)
    var depth: CGFloat = 5

    func makeBody(configuration: Configuration) -> some View {
        ChunkyButton(configuration: configuration, color: color, edgeColor: edgeColor, depth: depth)
    }


    private struct ChunkyButton: View {
        let configuration: ButtonStyleConfiguration
        let color: Color
        let edgeColor: Color
        let depth: CGFloat
        @Environment(\.isEnabled) private var isEnabled
        var body: some View {
            let pressed = configuration.isPressed

             configuration.label
                .foregroundStyle(isEnabled ? Color.black : Color(hex: 0x6a6a6a))
                .background(isEnabled ? color : Color(hex: 0x2a2a2a), in: RoundedRectangle(cornerRadius: 16))
                .offset(y: pressed ? depth : 0)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(isEnabled ? edgeColor : Color(hex: 0x1c1c1c))
                        .offset(y: depth)
                )
                .padding(.bottom, depth)
                .animation(.easeOut(duration: 0.08), value: pressed)
                .animation(.easeOut(duration: 0.2), value: isEnabled)
                .sensoryFeedback(.impact(weight: .medium), trigger: pressed) {_, new in new}
        }
    }
}