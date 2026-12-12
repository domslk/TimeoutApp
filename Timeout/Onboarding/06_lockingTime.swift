import SwiftUI
import Inject

struct LockingTime: View {
    @ObserveInjection var inject
    @Environment(OnboardingAnswers.self) private var onboardingAnswers
    @Environment(ScreenTimeManager.self) private var screenTimeManager
    @State var minutes: Int = 5
    
    var body: some View {
        VStack {
            QuestionScreen(
                title: "How often do we step in?",
                subtitle: "Set how often you want to stop your scrolling and answer flashcards to get back in.",
                onContinue: {
                    onboardingAnswers.lockingTime = minutes
                    screenTimeManager.timeToLock = minutes
                },
                canContinue: minutes > 0,
                nextScreen: {
                    ScreenTimePermissionView()
                },
                content: {
                    SlidePicker(maxNumber: 30, unit: "minutes", currentNumber: $minutes)
                }
            )
        }
        .enableInjection()
       
    }
}