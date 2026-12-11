import SwiftUI
import Inject

struct CardsToUnlockView: View {
    @ObserveInjection var inject
    @Environment(OnboardingAnswers.self) private var onboardingAnswers
    @Environment(ScreenTimeManager.self) private var screenTimeManager
    @State var cardCount: Int = 5
    
    var body: some View {
        VStack {
            QuestionScreen(
                title: "How many flashcards do you want to answer before unlocking?",
                subtitle: "We recommend 5 for the optimal scroll-study experience.",
                onContinue: {
                    onboardingAnswers.cardsToUnlock = cardCount
                    screenTimeManager.cardsToUnlock = cardCount
                },
                canContinue: cardCount > 0,
                nextScreen: {
                    ScreenTimePermissionView()
                },
                content: {
                    SlidePicker(maxNumber: 20, unit: "cards", currentNumber: $cardCount)
                }
            )
        }
        .enableInjection()
       
    }
}