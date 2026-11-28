import SwiftUI
import Inject


struct CodeField: View {
    @Binding var code: String
    var length: Int = 6

    @FocusState private var focused: Bool
    


    var body: some View {
        ZStack {
            TextField("", text: $code)
                .keyboardType(.numberPad)
                .textContentType(.oneTimeCode)
                .focused($focused)
                .opacity(0.01)
                .onChange(of: code) {_, new in
                    code = String(new.filter(\.isNumber).prefix(length))
                }

            HStack(spacing: 8) {
                ForEach(0..<length, id: \.self) { i in
                    let digits = Array(code)
                    let isCurrent = focused && i == min(code.count, length - 1)

                    Text(i < digits.count ? String(digits[i]) : "")
                        .font(.custom("BricolageGrotesque-SemiBold", size: 24))
                        .frame(maxWidth: .infinity)
                        .frame(height: 60)
                        .background(Color(hex: 0x1B1B1B), in: RoundedRectangle(cornerRadius: 14))
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .strokeBorder(Color(hex: isCurrent ? 0x5A5A5A : 0x363636), lineWidth: 1)
                        )

                    
                }
            }
            .contentShape(Rectangle())
            .onTapGesture {
                focused = true
            }
            .onAppear {
                focused = true
            }
        }

        
    }
}