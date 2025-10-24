//
//  ViewController.swift
//  ThemeManager
//
//  Created by Tihitinaw Buzuwek on 05/10/2025.
//

import UIKit

class HomeViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpBackground()
        setUpView()
        
        print(" lang code  \(String(describing: Locale.current.language.languageCode))")
        print(" region code \(Locale.current.region ?? "region")")
        print(" preferredLanguages \(Locale.preferredLanguages)")
    }
    
    @objc func goToThemes() {
       let themeVC = ThemesViewController()
       navigationItem.backBarButtonItem = UIBarButtonItem()
        
       self.navigationController?.pushViewController(themeVC, animated:true)
    }
    
    func setUpBackground() {
        view.backgroundColor =  ColorSet.shared.backgroundColor
    }
    
    
    func setUpView() {
        let titleLabel = UILabel()
        titleLabel.textAlignment = .center
        titleLabel.text = NSLocalizedString("my app", comment: "title for the app")
        titleLabel.font = .systemFont(ofSize: 30, weight: .bold)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.textColor = ColorSet.shared.primaryColor
        
        
      
        
        let goToThemesButton = UIButton(type:.system)
        goToThemesButton.setTitle(NSLocalizedString("go to theme", comment: ""), for: .normal)
        goToThemesButton.addTarget(self, action: #selector(goToThemes), for: .touchUpInside)
        goToThemesButton.bounds.size = CGSize(width: 300, height: 50)
        goToThemesButton.translatesAutoresizingMaskIntoConstraints = false
        goToThemesButton.tintColor = ColorSet.shared.secondaryColor
        
        
        
        view.addSubview(titleLabel)
        view.addSubview(goToThemesButton)
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 50),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            goToThemesButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            goToThemesButton.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
        ])
    }


}

