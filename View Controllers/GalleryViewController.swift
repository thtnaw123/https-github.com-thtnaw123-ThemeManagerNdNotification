//
//  GalleryViewController.swift
//  ThemeManager
//
//  Created by Tihitinaw Buzuwek on 05/10/2025.
//

import UIKit

class GalleryViewController: UIViewController {
    let images = ["nature", "sunset", "nature","sunset"]

     var scrollView: UIScrollView = {
            let scroll = UIScrollView()
            scroll.translatesAutoresizingMaskIntoConstraints = false
            scroll.showsVerticalScrollIndicator = true
            return scroll
        }()

     var contentView: UIView = {
            let view = UIView()
            view.translatesAutoresizingMaskIntoConstraints = false
            return view
        }()

    
    var containerStackView: UIStackView! = {
        var stackView = UIStackView()
        stackView.axis = .vertical
        stackView.distribution = .fillEqually
        stackView.spacing = 10
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()

    

    override func viewDidLoad() {
        super.viewDidLoad()
//        requestPermissionsPhoto(viewController: self)
        setUpBackground()
        setUpScrollView()
        setUpContentView()
        setUpContainerContent()
        setUpImages()
    }
    
    func setUpBackground() {
        view.backgroundColor =  ColorSet.shared.backgroundColor
    }
    
    
     func setUpScrollView() {
           view.addSubview(scrollView)
           NSLayoutConstraint.activate([
               scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
               scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
               scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
               scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
           ])
       }

        func setUpContentView() {
           scrollView.addSubview(contentView)
           NSLayoutConstraint.activate([
               contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
               contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
               contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
               contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
               contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
           ])
       }
    
    
    func setUpContainerContent() {
        let addPhotoButton = UIButton(type: .contactAdd)
        addPhotoButton.addTarget(self, action: #selector(requestCameraPermission), for: .touchUpInside)
        addPhotoButton.translatesAutoresizingMaskIntoConstraints=false
        
        contentView.addSubview(containerStackView)
        contentView.addSubview(addPhotoButton)
        NSLayoutConstraint.activate([
            addPhotoButton.topAnchor.constraint(equalTo: contentView.topAnchor),
            addPhotoButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor,constant: -20),
            containerStackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 30),
            containerStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            containerStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            containerStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),
           
            
        ])
        
    }
    @objc func requestCameraPermission(){
//        requestPermissionsForCamera(viewConroller: self)
    }


    
    func setUpImages() {
        for imageName in images {
            let imageView = UIImageView(image: UIImage(named: imageName))
            imageView.contentMode = .scaleAspectFit
            imageView.heightAnchor.constraint(equalToConstant: 200).isActive = true
            imageView.tintColor = .systemBrown
            containerStackView.addArrangedSubview(imageView)
        }
    }
    

}
