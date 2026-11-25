//
//  DeviceActivityMonitorExtension.swift
//  MonitorExtension
//
//  Created by Domen on 11/1/26.
//

import DeviceActivity
import ManagedSettings
import FamilyControls
import Foundation


// Optionally override any of the functions below.
// Make sure that your class name matches the NSExtensionPrincipalClass in your Info.plist.
class DeviceActivityMonitorExtension: DeviceActivityMonitor {
    let store = ManagedSettingsStore();
    
    override func intervalDidStart(for activity: DeviceActivityName) {
        super.intervalDidStart(for: activity)
        
        // Handle the start of the interval.
    }
    
    override func intervalDidEnd(for activity: DeviceActivityName) {
        super.intervalDidEnd(for: activity)
        
        // Handle the end of the interval.
    }
    
    override func eventDidReachThreshold(_ event: DeviceActivityEvent.Name, activity: DeviceActivityName) {
        super.eventDidReachThreshold(event, activity: activity)
        
        let defaults = UserDefaults(suiteName: "group.com.currentapps.timeout")
        guard let data = defaults?.data(forKey: "lockedSelection"),
                let selection = try? JSONDecoder().decode(FamilyActivitySelection.self, from: data)
        else {return}
        
        store.shield.applicationCategories = .specific(selection.categoryTokens);
        store.shield.webDomains = selection.webDomainTokens;
        store.shield.applications = selection.applicationTokens;
        
        defaults?.set(true, forKey: "areAppsLocked")
        
        
    }
    
    override func intervalWillStartWarning(for activity: DeviceActivityName) {
        super.intervalWillStartWarning(for: activity)
        
        // Handle the warning before the interval starts.
    }
    
    override func intervalWillEndWarning(for activity: DeviceActivityName) {
        super.intervalWillEndWarning(for: activity)
        
        // Handle the warning before the interval ends.
    }
    
    override func eventWillReachThresholdWarning(_ event: DeviceActivityEvent.Name, activity: DeviceActivityName) {
        super.eventWillReachThresholdWarning(event, activity: activity)
        
        // Handle the warning before the event reaches its threshold.
    }
}
