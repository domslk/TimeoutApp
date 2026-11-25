import SwiftUI
import Inject

struct studyTimePerDay: View {
    @ObserveInjection var inject
    @Environment(OnboardingAnswers.self) private var onboardingAnswers
    static let questionsList = [
        Question(id: UUID(), image: nil, title: "I don't study at all", dbid: "not_at_all"),
        Question(id: UUID(), image: nil, title: "I barely do my homework", dbid: "rarely"),
        Question(id: UUID(), image: nil, title: "I study when I really need to", dbid: "slightly"),
        Question(id: UUID(), image: nil, title: "Around an hour per day", dbid: "decent"),
        Question(id: UUID(), image: nil, title: "I'm always studying", dbid: "nerd"),
    ]

    @State var selectedIDs: Set<UUID> = []
    var body: some View {
        VStack {
            QuestionScreen(
                title: "How much time do you actually spend studying per day?",
                subtitle: "(an estimate is fine)",
                onContinue: {
                    onboardingAnswers.studyTimePerDay = Self.questionsList
                    .first { selectedIDs.contains($0.id) }?.dbid
                },
                canContinue: !selectedIDs.isEmpty,
                nextScreen: {
                    ScreenTimePermissionView()
                },
                content: {
                    questionsView(questions: Self.questionsList, selectedIDs: $selectedIDs)
                }
            )
        }
        .enableInjection()
       
    }
}