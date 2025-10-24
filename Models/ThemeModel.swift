//
//  ThemeModel.swift
//  ThemeManager
//
//  Created by Tihitinaw Buzuwek on 05/10/2025.
//

struct ThemeData: Codable {
    let theme: [Theme]
}

struct Theme: Codable {
    let elementName: String
    let fontSize: Int
    let textColor: String
    let backgroundColor: String
}




