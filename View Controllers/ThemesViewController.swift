//
//  ThemesViewController.swift
//  ThemeManager
//
//  Created by Tihitinaw Buzuwek on 05/10/2025.
//

import UIKit

class ThemesViewController: UIViewController {
    let changeThemeButton = UIButton(type:.system)

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpBackground()
        setUpView()
//        navigationItem.leftBarButtonItem = UIBarButtonItem(image: image, style: .plain, target: self, action: #selector(navigate))
        
    }
    
  
    func setUpBackground() {
        view.backgroundColor =  ColorSet.shared.backgroundColor
    }
    
    func setUpView() {
        setInitialIcon()
        changeThemeButton.addTarget(self, action: #selector(changeTheme), for: .touchUpInside)
        changeThemeButton.bounds.size = CGSize(width: 340, height: 50)
        changeThemeButton.tintColor = ColorSet.shared.secondaryColor
        changeThemeButton.translatesAutoresizingMaskIntoConstraints = false

        
        view.addSubview(changeThemeButton)
        NSLayoutConstraint.activate([
            changeThemeButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            changeThemeButton.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    @objc func changeTheme() {
        let isDarkMode = ThemeManager.shared.changeTheme()
        switchButtonIcon(isDarkMode: isDarkMode)
        
    }
    
    func switchButtonIcon(isDarkMode: Bool){
        if(isDarkMode){
            changeThemeButton.setImage(ImageManager.shared.lightIcon, for: .normal)
        }else{
            changeThemeButton.setImage(ImageManager.shared.darkIcon, for: .normal)
        }
    }
    
    func setInitialIcon(){
        switchButtonIcon(isDarkMode: ThemeManager.shared.isDarkTheme())
    }

    

}
