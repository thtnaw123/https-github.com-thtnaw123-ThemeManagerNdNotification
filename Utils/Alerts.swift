//
//  Alerts.swift
//  ThemeManager
//
//  Created by Tihitinaw Buzuwek on 09/10/2025.
//

import UIKit

func showDeniedPermissionAlertForPhoto(viewController: UIViewController) {
    
    let alert = UIAlertController(title: "Permission Denied", message: "Allow Permission to access your photo library", preferredStyle: .alert)
    alert.addAction(
        UIAlertAction(title: "Settings", style: .default) { (_) in
            if #available(iOS 14.0, *) {
                UIApplication.shared.open(URL(string: UIApplication.openSettingsURLString)!)
            } else {
                print("can't open settings")
            }
        }
    )
    
    alert.addAction(
    UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
    DispatchQueue.main.async {
        viewController.present(alert, animated: true)
    }}


func showAlertWhenPermissionDenied(viewController: UIViewController) {
    let alert = UIAlertController(title: "Permission Denied", message: "Please allow permission to access your camera", preferredStyle: .alert)
    alert.addAction(UIAlertAction(title: "cancel", style: .cancel, handler: nil))

    alert.addAction(UIAlertAction(title: "Open Settings", style: .default) { _ in
        if let appSetting = URL(string: UIApplication.openSettingsURLString)  {
            if(UIApplication.shared.canOpenURL(appSetting)){
                UIApplication.shared.open(appSetting)
            }
        }
    })
    
    DispatchQueue.main.async {
        viewController.present(alert, animated: true)
    }
}
