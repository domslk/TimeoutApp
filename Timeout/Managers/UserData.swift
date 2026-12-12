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