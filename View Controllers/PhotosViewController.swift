//
//  PhotosViewController.swift
//  ThemeManager
//
//  Created by Tihitinaw Buzuwek on 08/10/2025.
//

import UIKit
import PhotosUI

class PhotosViewController: UIViewController{
     let imageView = UIImageView()
     let pickButton = UIButton(type: .system)
     var fetchResult: PHFetchResult<PHAsset>?
    
    
    override func viewDidLoad() {
        setupUI()
    }
    
    private func setupUI() {
            imageView.contentMode = .scaleAspectFit
            imageView.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(imageView)

            pickButton.setTitle("Pick Image", for: .normal)
            pickButton.addTarget(self, action: #selector(pickImageTapped), for: .touchUpInside)
            pickButton.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(pickButton)

            NSLayoutConstraint.activate([
                imageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                imageView.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -100),
                imageView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.8),
                imageView.heightAnchor.constraint(equalTo: imageView.widthAnchor),

                pickButton.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 20),
                pickButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
            ])
    }
    
    @objc func pickImageTapped(){
        requestPermissionsPhoto(viewController: self)
        let fetchOptions = PHFetchOptions()
        fetchOptions.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
        fetchResult = PHAsset.fetchAssets(with: .image, options: fetchOptions)

        guard let fetchResult = fetchResult, fetchResult.count > 0 else {
                   print("No photos found")
                   return
        }

        let asset = fetchResult.object(at: 1)
        print("assets count: \(fetchResult.count)")
        displayImage(for: asset)
    }
    
    func displayImage(for asset: PHAsset){
        let manager = PHImageManager.default()
        let targetSize = CGSize(width: 600, height: 600)
        let options = PHImageRequestOptions()
        options.deliveryMode = .highQualityFormat
        options.isSynchronous = false

        manager.requestImage(for: asset,
                                   targetSize: targetSize,
                                   contentMode: .aspectFit,
                                   options: options)
        {  [weak self] (image, info) in
        guard let self = self, let image = image else { return }
                  DispatchQueue.main.async {
                      self.imageView.image = image
                  }
        }
    }
    
}
