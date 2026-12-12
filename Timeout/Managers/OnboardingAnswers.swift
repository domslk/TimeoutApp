import SwiftUI
import Supabase

@Observable 
class OnboardingAnswers {
    var phoneTimePerDay: String? = nil
    var studyTimePerDay: String? = nil
    var dailyStudyGoal: Int? = nil
    var cardsToUnlock: Int? = nil
    var lockingTime: Int? = nil
    var name: String? = nil
    var username: String? = nil
    private struct UsersDataRow: Encodable {
        let id: UUID
        let phoneTimePerDay: String?
        let studyTimePerDay: String?
        let dailyStudyGoal: Int?
        let cardsToUnlock: Int?
        let lockingTime: Int?
        let name: String?
        let username: String?
        enum CodingKeys: String, CodingKey {
            case id
            case phoneTimePerDay = "time_spent_on_device_per_day"
            case studyTimePerDay = "time_spent_studying_per_day"
            case dailyStudyGoal = "daily_goal_study_minutes"
            case cardsToUnlock = "cards_to_unlock"
            case lockingTime = "minutes_until_lock"
            case name = "display_name"
            case username = "username"
        }
    }

    func save() async throws {
        let userId = try await supabase.auth.session.user.id

        let row = UsersDataRow(
            id: userId,
            phoneTimePerDay: phoneTimePerDay,
            studyTimePerDay: studyTimePerDay,
            dailyStudyGoal: dailyStudyGoal,
            cardsToUnlock: cardsToUnlock,
            lockingTime: lockingTime,
            name: name,
            username: username
        )

        try await supabase.from("users_data").upsert(row).execute()
    }
}
