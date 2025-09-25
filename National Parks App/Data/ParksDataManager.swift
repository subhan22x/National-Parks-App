//
//  ParksDataManager.swift
//  National Parks App
//
//  Created by Mert on 9/17/25.
//

import Foundation
import Combine
import SwiftUI

class ParksDataManager: ObservableObject {
    @Published var parks: [CatalogItem] = []
    @Published var favorites: [CatalogItem] = []
    @AppStorage("favoriteParks") private var favoriteIdsData: Data = Data()
    
    init() {
        loadParks()
        loadFavorites()
    }
    
    // Load parks data from hardcoded Swift data
    private func loadParks() {
        parks = createParksData()
        print("Successfully loaded \(parks.count) parks from hardcoded data")
        
        // Load favorites after parks are loaded
        if !favoriteIdsData.isEmpty,
           let favoriteIds = try? JSONDecoder().decode([String].self, from: favoriteIdsData) {
            updateFavoritesFromStoredData(favoriteIds: favoriteIds)
        }
    }
    
    // Create parks data as hardcoded Swift data
    private func createParksData() -> [CatalogItem] {
        return [
            CatalogItem(
                id: "1",
                title: "Yellowstone National Park",
                subtitle: "Wyoming, Montana, Idaho",
                details: "Yellowstone National Park is America's first national park. It spans 2.2 million acres across Wyoming, Montana, and Idaho, featuring geysers, hot springs, and diverse wildlife including bison, bears, and wolves.",
                imageName: "yellowstone",
                isFavorite: false
            ),
            CatalogItem(
                id: "2",
                title: "Grand Canyon National Park",
                subtitle: "Arizona",
                details: "The Grand Canyon is one of the world's most spectacular natural wonders. Carved by the Colorado River over millions of years, it reveals nearly 2 billion years of Earth's geological history.",
                imageName: "grand_canyon",
                isFavorite: false
            ),
            CatalogItem(
                id: "3",
                title: "Yosemite National Park",
                subtitle: "California",
                details: "Yosemite is renowned for its granite cliffs, waterfalls, clear streams, and giant sequoia groves. It's home to iconic landmarks like Half Dome and El Capitan.",
                imageName: "yosemite",
                isFavorite: false
            ),
            CatalogItem(
                id: "4",
                title: "Great Smoky Mountains National Park",
                subtitle: "Tennessee, North Carolina",
                details: "The Great Smoky Mountains National Park is the most visited national park in America. It features ancient mountains, diverse wildlife, and preserved Southern Appalachian mountain culture.",
                imageName: "smoky_mountains",
                isFavorite: false
            ),
            CatalogItem(
                id: "5",
                title: "Zion National Park",
                subtitle: "Utah",
                details: "Zion National Park is known for its dramatic red cliffs and narrow slot canyons. The Virgin River has carved deep canyons through the red and tan colored Navajo Sandstone.",
                imageName: "zion",
                isFavorite: false
            ),
            CatalogItem(
                id: "6",
                title: "Acadia National Park",
                subtitle: "Maine",
                details: "Acadia National Park protects the natural beauty of the highest rocky headlands along the Atlantic coastline of the United States. It features rugged coastlines, pristine lakes, and forested mountains.",
                imageName: "acadia",
                isFavorite: false
            ),
            CatalogItem(
                id: "7",
                title: "Rocky Mountain National Park",
                subtitle: "Colorado",
                details: "Rocky Mountain National Park features majestic mountain views, diverse wildlife, and 300 miles of hiking trails. The park's high altitude provides spectacular alpine scenery.",
                imageName: "rocky_mountain",
                isFavorite: false
            ),
            CatalogItem(
                id: "8",
                title: "Glacier National Park",
                subtitle: "Montana",
                details: "Glacier National Park is known as the 'Crown of the Continent' due to its pristine ecosystems. It features dramatic peaks, glacial-carved valleys, and over 700 lakes.",
                imageName: "glacier",
                isFavorite: false
            )
        ]
    }
    
    // Load favorites from AppStorage
    private func loadFavorites() {
        if !favoriteIdsData.isEmpty,
           let favoriteIds = try? JSONDecoder().decode([String].self, from: favoriteIdsData) {
            updateFavoritesFromStoredData(favoriteIds: favoriteIds)
        }
    }
    
    // Update favorites array based on stored favorite IDs
    private func updateFavoritesFromStoredData(favoriteIds: [String]) {
        // Update isFavorite property in parks array
        for i in 0..<parks.count {
            parks[i].isFavorite = favoriteIds.contains(parks[i].id)
        }
        
        // Update favorites array
        favorites = parks.filter { $0.isFavorite }
    }
    
    // Toggle favorite status for a park
    func toggleFavorite(for park: CatalogItem) {
        // Find the park in the parks array and update its favorite status
        if let index = parks.firstIndex(where: { $0.id == park.id }) {
            parks[index].isFavorite.toggle()
            
            // Update favorites array
            if parks[index].isFavorite {
                favorites.append(parks[index])
            } else {
                favorites.removeAll { $0.id == park.id }
            }
            
            // Save to UserDefaults
            saveFavorites()
        }
    }
    
    // Save favorites to AppStorage
    private func saveFavorites() {
        let favoriteIds = favorites.map { $0.id }
        if let data = try? JSONEncoder().encode(favoriteIds) {
            favoriteIdsData = data
        }
    }
}
