//
//  ScheduleNotification.swift
//  ThemeManager
//
//  Created by Tihitinaw Buzuwek on 08/10/2025.
//

import Foundation
import UIKit


    
func scheduleNotification(message: String) {
    let content = UNMutableNotificationContent()
    content.title = "Theme"
    content.body = message
    content.sound = UNNotificationSound.default
    
    let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 2, repeats: false)
    
    let request = UNNotificationRequest(identifier: "test", content: content, trigger: trigger)
    
    UNUserNotificationCenter.current().add(request)
}


