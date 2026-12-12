import SwiftUI
import Supabase

@MainActor
@Observable
class UserData {
    let defaults = UserDefaults(suiteName: "group.com.currentapps.timeout")
    
    
    var name: String? {
        didSet {
            defaults?.set(name, forKey: "userdata_name")
        }
    }
    var username: String? {
        didSet {
            defaults?.set(username, forKey: "userdata_username")
        }
    }

    var streak: String = "0" {
        didSet{
            defaults?.set(streak, forKey: "userdata_streak")
        }
    }

    var bestStreak: String = "0" {
        didSet{
            defaults?.set(bestStreak, forKey: "userdata_beststreak")
        }
    }

    var learningTimeThisWeekMinutes: Int = 0 {
        didSet{
            defaults?.set(learningTimeThisWeekMinutes, forKey: "userdata_learningtimethisweekminutes")
        }
    }

    init() {
        name = defaults?.string(forKey: "userdata_name")
        username = defaults?.string(forKey: "userdata_username")
    }
    

    private struct Row: Decodable {
        let name: String?
        let username: String?
        let lockingTime: Int?

        enum CodingKeys: String, CodingKey {
            case name = "display_name"
            case username
            case lockingTime = "minutes_until_lock"
        }
    }

    private struct Streaks: Decodable {
        let current_streak: Int
        let best_streak: Int
    }

    struct StudyTime: Decodable {
        let today_minutes: Int
        let week_minutes: Int
        let month_minutes: Int
        let year_minutes: Int
    }

    func pullData(screenTime: ScreenTimeManager) async {
        do {
            let userId = try await supabase.auth.session.user.id
            let row: Row = try await supabase
                                        .from("users_data")
                                        .select("display_name, username, minutes_until_lock")
                                        .eq("id", value: userId)
                                        .single()
                                        .execute()
                                        .value

            name = row.name
            username = row.username

            if let t = row.lockingTime, t != screenTime.timeToLock {
                screenTime.timeToLock = t
                screenTime.startMonitoring()
            }

            let streaks: Streaks = try await supabase
                                    .rpc("get_streaks", params: ["tz": TimeZone.current.identifier])
                                    .single()
                                    .execute()
                                    .value

            streak = String(streaks.current_streak)
            bestStreak = String(streaks.best_streak)

            let studyTime: StudyTime = try await supabase
                                    .rpc("get_study_time", params: ["tz": TimeZone.current.identifier])
                                    .single()
                                    .execute()
                                    .value

            learningTimeThisWeekMinutes = studyTime.week_minutes
        } catch {
            print("Failed to pull data from database: ", error)
        }
    }

    func updateName(_ newName: String) async throws {
        let trimmed = newName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        let userId = try await supabase.auth.session.user.id

        try await supabase
            .from("users_data")
            .update(["display_name": trimmed])
            .eq("id", value: userId)
            .execute()

        name = trimmed
    }

    func updateUsername(_ newUsername: String) async throws {
        let trimmed = newUsername.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        let userId = try await supabase.auth.session.user.id

        try await supabase
                    .from("users_data")
                    .update(["username": trimmed])
                    .eq("id", value: userId)
                    .execute()

        username = trimmed
    }

    func updateLockingTime(_ newTime: Int) async throws {
        let userId = try await supabase.auth.session.user.id

        try await supabase
                    .from("users_data")
                    .update(["minutes_until_lock": newTime])
                    .eq("id", value: userId)
                    .execute()
        
    }

}