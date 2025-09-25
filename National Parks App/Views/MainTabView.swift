//
//  MainTabView.swift
//  National Parks App
//
//  Created by Mert on 9/17/25.
//

import SwiftUI

struct MainTabView: View {
    @StateObject private var dataManager = ParksDataManager()
    
    var body: some View {
        TabView {
            // Parks Catalog Tab
            CatalogGridView(dataManager: dataManager)
                .tabItem {
                    Image(systemName: "mountain.2")
                    Text("Parks")
                }
            
            // Favorites Tab
            FavoritesView(dataManager: dataManager)
                .tabItem {
                    Image(systemName: "heart.fill")
                    Text("Favorites")
                }
            
            // About Tab
            AboutView()
                .tabItem {
                    Image(systemName: "info.circle")
                    Text("About")
                }
        }
        .accentColor(.blue)
    }
}

#Preview {
    MainTabView()
}


