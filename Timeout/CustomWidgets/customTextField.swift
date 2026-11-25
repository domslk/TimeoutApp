import SwiftUI
import Inject

enum TextFieldType {
    case email
    case password
    case text
    case number
}

struct customTextField: View {
    @ObserveInjection var inject

    var placeholder: String
    @State private var email = ""

    var body: some View {
        VStack {
            TextField("Email", text: $email)
                .keyboardType(.emailAddress)
                .textContentType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding(.horizontal, 16)
                .frame(height: 56)
                .background(Color(hex: 0x1B1B1B), in: RoundedRectangle(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(Color(hex: 0x363636), lineWidth: 1)
                )
        }
        .font(.custom("BricolageGrotesque-Regular", size: 17))
        .textFieldStyle(.plain)
        .padding(.horizontal, 16)
        .enableInjection()
    }
}