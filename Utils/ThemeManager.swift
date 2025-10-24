//
//  ThemeManager.swift
//  ThemeManager
//
//  Created by Tihitinaw Buzuwek on 06/10/2025.
//

import UIKit
class ThemeManager: NSObject {
    static let shared = ThemeManager()
    let userDefaults = UserDefaults.standard
    private override init(){}

    func changeTheme() -> Bool {
        if isDarkTheme() {
            scheduleNotification(message:"theme changed to light")
            setTheme(toDarkMode: false)
            return false;
        } else {
            setTheme(toDarkMode: true)
            scheduleNotification(message:"theme changed to dark")
            return true;
        }
    }
    
    
    func applyInitialTheme(window:UIWindow) {
        if userDefaults.object(forKey: "isDarkMode") == nil {
            saveTheme(isDarkMode: false)
        }
        if isDarkTheme() {
            window.overrideUserInterfaceStyle = .dark
        }else{
            window.overrideUserInterfaceStyle = .light
        }
    }
    
    func isDarkTheme() -> Bool {
        return userDefaults.bool(forKey: "isDarkMode")
    }
    
    func saveTheme(isDarkMode:Bool){
        userDefaults.set(isDarkMode, forKey: "isDarkMode")
    }
    
    func setTheme(toDarkMode:Bool){
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene else{
            return
        }
        let windows = windowScene.windows
        
        if(toDarkMode){
            windows.forEach { $0.overrideUserInterfaceStyle = .dark }
            saveTheme(isDarkMode: true)
        }else{
            windows.forEach { $0.overrideUserInterfaceStyle = .light }
            saveTheme(isDarkMode: false)
        }

    }
           
        
}
