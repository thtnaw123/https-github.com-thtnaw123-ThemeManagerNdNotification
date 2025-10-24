//
//  MTViewController.swift
//  ThemeManager
//
//  Created by Tihitinaw Buzuwek on 06/10/2025.
//

import UIKit

class MainTabBarViewController: UITabBarController {
    var imageSource = ImageManager.shared
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let homeNav = UINavigationController(rootViewController: HomeViewController())
        
        homeNav.tabBarItem = UITabBarItem(title:"Home",image: imageSource.houseIcon,tag:0)
        let galleryVC = GalleryViewController()
        galleryVC.tabBarItem = UITabBarItem(title:"Gallery",image: imageSource.galleryIcon,tag:1)
        
        let settingsVC = SettingsViewController()
        settingsVC.tabBarItem = UITabBarItem(title:"Settings",image: imageSource.settingIcon,tag:2)

        let photoVC = PhotosViewController()
        photoVC.tabBarItem = UITabBarItem(title:"Photo",image: imageSource.galleryIcon,tag:3)
        
        let optionsVC = OptionsViewController()
        optionsVC.tabBarItem = UITabBarItem(title:"Options",image: imageSource.optionsIcon,tag:4)
        
        viewControllers = [homeNav,galleryVC,settingsVC,photoVC,optionsVC]
    }
 

}
