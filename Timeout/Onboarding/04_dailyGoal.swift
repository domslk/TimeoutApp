import SwiftUI
import Inject


struct DailyGoalView: View {
    @ObserveInjection private var inject
    @Environment(OnboardingAnswers.self) private var onboardingAnswers
    static let goalPick = [
        Question(id: UUID(), image: nil, title: "5 min / day", dbid: "5"),
        Question(id: UUID(), image: nil, title: "10 min / day", dbid: "10"),
        Question(id: UUID(), image: nil, title: "20 min / day", dbid: "20"),
        Question(id: UUID(), image: nil, title: "30 min / day", dbid: "30"),
        Question(id: UUID(), image: nil, title: "1 hour / day", dbid: "60"),
    ]

    @State var selectedIDs: Set<UUID> = []


    var body: some View {
        VStack {
            QuestionScreen(
                title: "What's your daily study goal?",
                subtitle: "We'll help you reach it.",
                onContinue: {
                    onboardingAnswers.dailyStudyGoal = Self.goalPick
                    .first { selectedIDs.contains($0.id)}
                    .flatMap { Int($0.dbid) }
                },
                canContinue: !selectedIDs.isEmpty,
                nextScreen: {
                    CardsToUnlockView()
                },
                content: {
                    questionsView(questions: Self.goalPick, selectedIDs: $selectedIDs)
                }
            )
        }
        .enableInjection()
    }
}