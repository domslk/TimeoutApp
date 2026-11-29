import AuthenticationServices
import GoogleSignIn
import Supabase
import UIKit

final class socialAuth: NSObject, ASAuthorizationControllerDelegate {
    static let shared = socialAuth()

    private var appleContinuation: CheckedContinuation<ASAuthorizationAppleIDCredential, Error>? 


    func signInWithApple() async throws {
        let credentials = try await askApple()

        guard let tokenData = credentials.identityToken,
              let idToken = String(data: tokenData, encoding: .utf8) else {
                throw URLError(.badServerResponse)
        }

        try await supabase.auth.signInWithIdToken(
            credentials: .init(provider: .apple, idToken: idToken)
        )
    }


    private func askApple() async throws -> ASAuthorizationAppleIDCredential {
        try await withCheckedThrowingContinuation { continuation in
            appleContinuation = continuation

            let request = ASAuthorizationAppleIDProvider().createRequest()

            request.requestedScopes = [.email, .fullName]

            let controller = ASAuthorizationController(authorizationRequests: [request])

            controller.delegate = self
            controller.performRequests()
        }
    }

    func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
        if let credential = authorization.credential as? ASAuthorizationAppleIDCredential {
            appleContinuation?.resume(returning: credential)
        }
        else {
            appleContinuation?.resume(throwing: URLError(.unknown))
        }

        appleContinuation = nil
    }

    func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: any Error) {
        appleContinuation?.resume(throwing: error)
        appleContinuation = nil
    }




    func signInWithGoogle() async throws {
        guard let rootVC = UIApplication.shared.connectedScenes
            .compactMap({$0 as? UIWindowScene })
            .first?.keyWindow?.rootViewController else {return}

        let result = try await GIDSignIn.sharedInstance.signIn(withPresenting: rootVC)

        guard let idToken = result.user.idToken?.tokenString else {return}

        try await supabase.auth.signInWithIdToken(
            credentials: .init (
                provider: .google,
                idToken: idToken,
                accessToken: result.user.accessToken.tokenString
            )
        )
    }
}
