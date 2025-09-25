//
//  CatalogItem.swift
//  National Parks App
//
//  Created by Mert on 9/17/25.
//

import Foundation

struct CatalogItem: Identifiable {
    let id: String
    let title: String
    let subtitle: String
    let details: String
    let imageName: String
    var isFavorite: Bool = false
}
