//
//  ShieldActionExtension.swift
//  ShieldAction
//
//  Created by Domen on 11/7/26.
//

import ManagedSettings
import Foundation

// Override the functions below to customize the shield actions used in various situations.
// The system provides a default response for any functions that your subclass doesn't override.
// Make sure that your class name matches the NSExtensionPrincipalClass in your Info.plist.
class ShieldActionExtension: ShieldActionDelegate {
    
    let defaults = UserDefaults(suiteName: "group.com.currentapps.timeout")
    
    
    override func handle(action: ShieldAction, for application: ApplicationToken, completionHandler: @escaping (ShieldActionResponse) -> Void) {
        // Handle the action as needed.
        switch action {
        case .primaryButtonPressed:
            //shared?.set(true, forKey: "openedFromShield")
            print("primary")
            completionHandler(.openParentalControlsApp)
        case .secondaryButtonPressed:
            completionHandler(.close)
            print("secondary")
        case .firstSecondarySubmenuItemPressed:
            completionHandler(.openParentalControlsApp)
            print("secondary submenu")
        case .secondSecondarySubmenuItemPressed:
            print("second secondary submenu")
        case .thirdSecondarySubmenuItemPressed:
            print("third secondary submenu")
        @unknown default:
            completionHandler(.close)
        }
    }
    
    override func handle(action: ShieldAction, for webDomain: WebDomainToken, completionHandler: @escaping (ShieldActionResponse) -> Void) {
        switch action {
        case .primaryButtonPressed:
            //shared?.set(true, forKey: "openedFromShield")
            completionHandler(.openParentalControlsApp)
        case .secondaryButtonPressed:
            completionHandler(.close)
        case .firstSecondarySubmenuItemPressed:
            completionHandler(.close)
        case .secondSecondarySubmenuItemPressed:
            completionHandler(.close)
        case .thirdSecondarySubmenuItemPressed:
            completionHandler(.close)
        @unknown default:
            completionHandler(.close)
        }
    }
    
    override func handle(action: ShieldAction, for category: ActivityCategoryToken, completionHandler: @escaping (ShieldActionResponse) -> Void) {
        switch action {
        case .primaryButtonPressed:
            //shared?.set(true, forKey: "openedFromShield")
            completionHandler(.openParentalControlsApp)
        case .secondaryButtonPressed:
            completionHandler(.close)
        case .firstSecondarySubmenuItemPressed:
            completionHandler(.close)
        case .secondSecondarySubmenuItemPressed:
            completionHandler(.close)
        case .thirdSecondarySubmenuItemPressed:
            completionHandler(.close)
        @unknown default:
            completionHandler(.close)
        }
    }
}
