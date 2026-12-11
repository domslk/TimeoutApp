import SwiftUI
import Inject

enum TextFieldType {
    case email, password, text, number

    var keyboard: UIKeyboardType {
        switch self {
            case .email: .emailAddress
            case .number: .numberPad
            case .password, .text: .default
        }
    }


    var contentType: UITextContentType? {
        switch self {
            case .email : .emailAddress
            case .password: .password
            case .text, .number: nil
        }
    }




}

struct customTextField: View {
    @ObserveInjection var inject


    var label: String? = nil
    var placeholder: String
    var placeholderEasterEgg: String?
    var prefix: String?
    var autoCorrect: Bool = true
    var autoCapital: Bool = true

    private var currentPlaceholder: String {
        isFocused ? (placeholderEasterEgg ?? placeholder) : placeholder
    }
    var type: TextFieldType
    @Binding var text: String
    var onFocusChange: ((Bool) -> Void)? = nil

    @State private var isSecure = true
    @FocusState private var isFocused:Bool



    var body: some View {
        VStack {
            if let label {
                Text(label)
                    .font(.custom("BricolageGrotesque-Regular", size: 14))
                    .foregroundStyle(Color(hex: 0x8A8A8A))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, 5)
            }
            HStack {
                if let prefix {
                    Text(prefix)
                        .foregroundStyle(Color(hex: 0x8A8A8A))
                        .fixedSize()
                }
                field
                    .keyboardType(type.keyboard)
                    .textContentType(type.contentType)
                    .textInputAutocapitalization((type == .text && autoCapital == true ) ? .sentences : .never)
                    .autocorrectionDisabled(type != .text || autoCorrect == false)
                    .focused($isFocused)

                if (type == .password) {
                    Button {isSecure.toggle()}label: {
                        Image(systemName: isSecure ? "eye.slash":"eye")
                            .foregroundStyle(Color(hex: 0x8a8a8a))
                    }
                }
            }
            .font(.custom("BricolageGrotesque-Regular", size: 17))
            .textFieldStyle(.plain)
            .padding(.horizontal,16)
            .frame(height:56)
            .background(Color(hex: 0x1B1B1B), in: RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(Color(hex: isFocused ? 0x5A5A5A : 0x363636), lineWidth: 1)
            )
            .contentShape(Rectangle())
            .onTapGesture {
                isFocused = true
            }
        }
        .enableInjection()
        .onChange(of: isFocused) {_, focused in
            onFocusChange?(focused)
        }

    }

    @ViewBuilder
    private var field: some View {
        if type == .password && isSecure {
            SecureField(currentPlaceholder, text: $text)
        }
        else {
            TextField(currentPlaceholder, text: $text)
        }
    }
}