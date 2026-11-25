import SwiftUI

struct phoneTimePerDay: View {
    @Environment(OnboardingAnswers.self) private var onboardingAnswers
    static let questionsList = [
        Question(id: UUID(), image: nil, title: "Around an hour", dbid: "around_1_hour"),
        Question(id: UUID(), image: nil, title: "2-3 hours", dbid: "2_3_hours"),
        Question(id: UUID(), image: nil, title: "4-5 hours", dbid: "4_5_hours"),
        Question(id: UUID(), image: nil, title: "6-7 hours", dbid: "6_7_hours"),
        Question(id: UUID(), image: nil, title: "8+ hours", dbid: "8_more_hours"),
    ]

    @State private var canContinue = false

    @State private var selectedIDs: Set<UUID> = []



    var body: some View {
        QuestionScreen(
            title: "How much time do you spend on your phone every day?", 
            subtitle: "(an estimate is fine)", 
            onContinue: {
                onboardingAnswers.phoneTimePerDay = Self.questionsList
                .first { selectedIDs.contains($0.id) }?.dbid
            }, 
            canContinue: !selectedIDs.isEmpty, 
            nextScreen: {
                studyTimePerDay()
            }, 
            content: {
                questionsView(questions: Self.questionsList, selectedIDs: $selectedIDs)
            },)

    }
}