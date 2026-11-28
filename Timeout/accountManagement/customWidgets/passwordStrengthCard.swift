import SwiftUI


struct PasswordStrengthCard: View{ 
    let password: String

    private var hasLength: Bool {password.count >= 8}
    private var hasNumber: Bool {password.contains(where: \.isNumber)}
    private var hasSymbol: Bool {password.contains {!$0.isLetter && !$0.isNumber && !$0.isWhitespace}}


    private var isLongLong: Bool {password.count >= 12}


    private var meetsRequirements: Bool { hasLength && hasNumber && hasSymbol }
    private var score: Int { [hasLength, hasNumber, hasSymbol, isLongLong].filter { $0 }.count }


    private var title: String {
        switch score {
        case 4: "Strong password"
        case 3: "Good password"
        case 2: "Okay password"
        default: "Weak password"
        }
    }



    var body: some View {
        VStack (alignment: .leading, spacing: 14){
            HStack {
                Text(title)
                    .font(.custom("BricolageGrotesque-SemiBold", size: 17))

                Spacer()
                Text(meetsRequirements ? "Ready to go" : "Not yet")
                    .font(.custom("BricolageGrotesque-Regular", size: 14))
                    .foregroundStyle(.gray)
            }

             HStack(spacing: 8) {
                ForEach(0..<4, id: \.self) { i in
                    Capsule()
                        .fill(i < score ? Color(hex: 0xe5e5e5) : Color(hex: 0x2a2a2a))
                        .frame(height: 5)
                }
            }

            HStack(spacing: 8) {
                hint("8+ characters", met: hasLength)
                dot
                hint("a number", met: hasNumber)
                dot
                hint("a symbol", met: hasSymbol)
            }
        }
        .padding(20)
        .background(Color(hex: 0x111111), in: RoundedRectangle(cornerRadius: 18))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(Color(hex: 0x2a2a2a), lineWidth: 1))
        .animation(.easeOut(duration: 0.2), value: score)
    }

    private func hint(_ text: String, met: Bool) -> some View {
        Text(text)
            .font(.custom("BricolageGrotesque-Regular", size: 15))
            .foregroundStyle(met ? Color(hex: 0x8a8a8a) : Color(hex: 0x444444))
    }

    private var dot: some View {
        Text("·").foregroundStyle(Color(hex: 0x444444))
    }
}