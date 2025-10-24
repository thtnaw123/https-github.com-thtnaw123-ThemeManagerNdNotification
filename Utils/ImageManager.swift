//
//  ImageManager.swift
//  ThemeManager
//
//  Created by Tihitinaw Buzuwek on 08/10/2025.
//
import UIKit

class ImageManager {
    static var shared = ImageManager()
    private init(){}
    
    let houseIcon = UIImage(systemName: "house")
    let galleryIcon = UIImage(systemName: "photo")
    let settingIcon = UIImage(systemName:"gearshape")
    let optionsIcon = UIImage(systemName: "ellipsis")
    
    let lightIcon = UIImage(systemName: "light.max")
    let darkIcon = UIImage(systemName: "moon")
    
}
