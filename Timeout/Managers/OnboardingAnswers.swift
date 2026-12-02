import SwiftUI
import Supabase

@Observable 
class OnboardingAnswers {
    var phoneTimePerDay: String? = nil
    var studyTimePerDay: String? = nil

    private struct UsersDataRow: Encodable {
        let id: UUID
        let phoneTimePerDay: String?
        let studyTimePerDay: String?


        enum CodingKeys: String, CodingKey {
            case id
            case phoneTimePerDay = "time_spent_on_device_per_day"
            case studyTimePerDay = "time_spent_studying_per_day"
        }
    }

    func save() async throws {
        let userId = try await supabase.auth.session.user.id

        let row = UsersDataRow(
            id: userId,
            phoneTimePerDay: phoneTimePerDay,
            studyTimePerDay: studyTimePerDay
        )

        try await supabase.from("users_data").upsert(row).execute()
    }
}
