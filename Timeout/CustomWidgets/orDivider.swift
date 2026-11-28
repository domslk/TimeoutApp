import SwiftUI

struct OrDivider: View{
    var body: some View {
        HStack(spacing: 12) {
            line
            Text("or")
                .font(.system(size: 14, design: .monospaced))
                .foregroundStyle(Color(hex: 0x5A5A5A))
            line
        }
    }


    private var line: some View {
        Rectangle()
            .fill(Color(hex: 0x2a2a2a))
            .frame(height:1)
    }
}