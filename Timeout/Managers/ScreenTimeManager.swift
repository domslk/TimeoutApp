//
//  ScreenTimeManager.swift
//  Timeout
//
//  Created by Domen on 10/27/26.
//

import SwiftUI
import FamilyControls
import ManagedSettings
import DeviceActivity


@Observable
class ScreenTimeManager {
    let center = AuthorizationCenter.shared; // center for allowing screen time
    let store = ManagedSettingsStore(); // locking & unlocking apps
    var isApproved = false;
    let defaults = UserDefaults(suiteName: "group.com.currentapps.timeout")
    
    var lockedSelection = FamilyActivitySelection() {
        didSet { saveSelection() }
    } // family controls picker for apps & categories
        
    var areAppsLocked = false {
        didSet { defaults?.set(areAppsLocked, forKey: "areAppsLocked")}
    }
    
    var timeToLock = 5 {
        didSet {defaults?.set(timeToLock, forKey: "timeToLock")}
    }
    
    var isMonitoring = false {
        didSet {defaults?.set(isMonitoring, forKey: "isMonitoringOn")}
    }

    var cardsToUnlock = 5 {
        didSet {defaults?.set(cardsToUnlock, forKey: "cardsToUnlock")}
    }
    
    
    var isPreview: Bool
    
    init(isPreview: Bool = false) {
        self.isPreview = isPreview;
        reloadAuthorizationStatus()
        loadSelection();
        areAppsLocked = defaults?.bool(forKey: "areAppsLocked") ?? false;
        isMonitoring = defaults?.bool(forKey: "isMonitoringOn") ?? false;
        getTimeToLock()
        getCardsToUnlock()
    }
    
    func getTimeToLock() {
        let saved = defaults?.integer(forKey: "timeToLock") ?? 0
        timeToLock = saved == 0 ? 5: saved
    }
    
    func refreshLockState() {
        areAppsLocked = defaults?.bool(forKey: "areAppsLocked") ?? false
    }

    func getCardsToUnlock() {
        let saved = defaults?.integer(forKey: "cardsToUnlock") ?? 0
        cardsToUnlock = saved == 0 ? 5 : saved  
    }
    
    func requestPermission() async {
        do {
            try await center.requestAuthorization(for: FamilyControlsMember.individual)
            print("Screen Time Status: \(center.authorizationStatus)")
        } catch {
            print("Screen Time failed: \(error)")
        }
        
        reloadAuthorizationStatus()
    }
    
    func reloadAuthorizationStatus() {
        guard !isPreview else {return}
        isApproved = center.authorizationStatus == .approved
    }
        
    
        
    // this saves the app & category selections
        
    func saveSelection() {
        let data = try? JSONEncoder().encode(lockedSelection);
        defaults?.set(data, forKey: "lockedSelection")
    }
        
    // this obv. loads the selections
        
    func loadSelection() {
        guard let data = defaults?.data(forKey: "lockedSelection"),
              let saved = try? JSONDecoder().decode(FamilyActivitySelection.self, from: data)
                else {return}
        
        lockedSelection = saved;
    }
    
    
    
    func toggleApps() {
        if (areAppsLocked){
            store.shield.applications = nil;
            store.shield.applicationCategories = nil;
            store.shield.webDomains = nil;
        } else {
            store.shield.applicationCategories = .specific(lockedSelection.categoryTokens);
            store.shield.webDomains = lockedSelection.webDomainTokens;
            store.shield.applications = lockedSelection.applicationTokens;
        }
        areAppsLocked = !areAppsLocked;
    }
    
    func lockApps() {
        store.shield.applicationCategories = .specific(lockedSelection.categoryTokens);
        store.shield.webDomains = lockedSelection.webDomainTokens;
        store.shield.applications = lockedSelection.applicationTokens;
        areAppsLocked = true;
    }
    
    func unlockApps() {
        store.shield.applications = nil;
        store.shield.applicationCategories = nil;
        store.shield.webDomains = nil;
        areAppsLocked = false;
    }
    
    func startMonitoring() {
        guard !isPreview else { return }
        
        isMonitoring = true;
        
        let activityCenter = DeviceActivityCenter()
        activityCenter.stopMonitoring([DeviceActivityName("daily")])
        
        let schedule = DeviceActivitySchedule(intervalStart: DateComponents(hour: 0, minute: 0), intervalEnd: DateComponents(hour:23, minute: 59), repeats: true)
        
        let event = DeviceActivityEvent(
            applications: lockedSelection.applicationTokens,
            categories: lockedSelection.categoryTokens,
            webDomains: lockedSelection.webDomainTokens,
            threshold: DateComponents(minute: timeToLock),
            includesPastActivity: false
        )
        
        do {
            try activityCenter.startMonitoring(
                DeviceActivityName("daily"),
                during: schedule,
                events: [DeviceActivityEvent.Name("event"): event]
            )
        } catch {
            print("Monitoring failed: \(error)")
        }
    }
    
    
    func stopMonitoring() {
        guard !isPreview else {return}
        
        isMonitoring = false
        let activityCenter = DeviceActivityCenter()
        activityCenter.stopMonitoring([DeviceActivityName("daily")])
    }
    
}
