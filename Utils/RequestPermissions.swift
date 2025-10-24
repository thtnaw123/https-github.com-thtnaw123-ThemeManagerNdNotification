//
//  RequestPermissionsPhoto.swift
//  ThemeManager
//
//  Created by Tihitinaw Buzuwek on 07/10/2025.
//

import Photos
import AVFoundation
import UIKit

func requestPermissionsPhoto(viewController: UIViewController) {
    PHPhotoLibrary.requestAuthorization { status in
        switch status {
            case .authorized:
                print("Authorized")
            case .limited:
                print("Limited")
            case .denied, .restricted:
                print("Denied or restricted")
                showDeniedPermissionAlertForPhoto(viewController: viewController)
            case .notDetermined:
                print("not determined")
            @unknown default:
                break
        }
    }
}




func requestPermissionsForCamera(viewConroller: UIViewController) {
    AVCaptureDevice.requestAccess(for: .video) { granted in
            if granted {
                print("granted")
            } else {
                AVCaptureDevice.requestAccess(for: .video) { granted in
                    if !granted {
                        showAlertWhenPermissionDenied(viewController: viewConroller)
                    }
                }
                print("denied")
            }
    }
}



func showAlert(){
    let alert = UIAlertController(title: "Permission Denied", message: "Please allow permission to access your camera", preferredStyle: .actionSheet)
    alert.addAction(UIAlertAction(title: "send", style: .default, handler:{ _ in
      print("alert")
    }))
    
    alert.addAction(UIAlertAction(title: "cancel", style: .cancel, handler: nil))
    
    
}

func requestPermissionForNotification(appDelgate: AppDelegate) {
    UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
        if granted {
            print("notification permission granted")
        } else {
            print("notification permission denied")
        }
    }
    UNUserNotificationCenter.current().delegate = appDelgate
}



   



//    UNMutableNotificationContent
    
//    UNTimeIntervalNotificationTrigger
//    UNCalendarNotificationTrigger
//    UNLocationNotificationTrigger
    
//    UNNotificationRequest
    
//    UNUserNotificationCenter






