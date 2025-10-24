//
//  SettingsViewController.swift
//  ThemeManager
//
//  Created by Tihitinaw Buzuwek on 05/10/2025.
//

import UIKit

class SettingsViewController: UIViewController {
    
    let containerStackView:UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.distribution = .fill
        stackView.spacing = 10
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpBackground()
        setUpContainerStackView()
        if let theme = getDataFromAsset(named: "ThemeData"){
            setUpView(themeData:theme)
        }
    }
    
    func setUpBackground() {
        view.backgroundColor =  ColorSet.shared.backgroundColor
    }
    
    func setUpContainerStackView(){
        view.addSubview(containerStackView)
        NSLayoutConstraint.activate([
            containerStackView.topAnchor.constraint(equalTo: view.topAnchor,constant: 140),
            containerStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            containerStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
        ])
    }
    
    
        
    func getDataFromAsset(named assetName: String) -> ThemeData? {
        if let jsonAsset = NSDataAsset(name: assetName) {
            do{
                let decoder = JSONDecoder()
                let theme = try decoder.decode(ThemeData.self, from:jsonAsset.data)
                return theme;
            } catch{
                print("Failed to decode JSON: \(error)")
            }
        }else{
            print("no asset named \(assetName)")
        }
        return nil
    }

    
    func setUpView(themeData:ThemeData){
        
        
        for theme in themeData.theme{
            
            let elmentStackView = UIStackView()
            elmentStackView.axis = .vertical
            elmentStackView.distribution = .fill
            elmentStackView.spacing = 10
            
            let  nameOfUiElement = makeLabel()
            let  fontSize=makeLabel()
            let  textColor = makeLabel()
            let  backgroundColor = makeLabel()
            
            nameOfUiElement.text = theme.elementName
            textColor.text = theme.textColor
            backgroundColor.text = theme.backgroundColor
            fontSize.text = String(theme.fontSize)
            
            elmentStackView.addArrangedSubview(nameOfUiElement)
            elmentStackView.addArrangedSubview(textColor)
            elmentStackView.addArrangedSubview(backgroundColor)
            elmentStackView.addArrangedSubview(fontSize)
            
            containerStackView.addArrangedSubview(elmentStackView)
            
        }
    }
    
        
    func makeLabel() -> UILabel{
        let label = UILabel()
        label.textColor = .label
        label.font = .systemFont(ofSize: 17, weight: .regular)
        return label
    }
        
    
   

}



