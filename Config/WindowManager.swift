//
//  WindowManager.swift
//  ThemeManager
//
//  Created by Tihitinaw Buzuwek on 07/10/2025.
//

import UIKit

class WindowManager{
    let windowScene: UIWindowScene
    
    init(windowScene: UIWindowScene) {
        self.windowScene = windowScene
    }
    
    func start() -> UIWindow {
        let window = UIWindow(frame: windowScene.coordinateSpace.bounds)
        window.rootViewController = MainTabBarViewController()
        window.windowScene = windowScene
        window.makeKeyAndVisible()
        
        ThemeManager.shared.applyInitialTheme(window: window)

        return window
    }
    

}
