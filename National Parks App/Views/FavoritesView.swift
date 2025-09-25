//
//  FavoritesView.swift
//  National Parks App
//
//  Created by Mert on 9/17/25.
//

import SwiftUI

struct FavoritesView: View {
    @ObservedObject var dataManager: ParksDataManager
    
    // Grid layout configuration
    private let columns = [
        GridItem(.adaptive(minimum: 160), spacing: 16)
    ]
    
    var body: some View {
        NavigationView {
            Group {
                if dataManager.favorites.isEmpty {
                    // Empty state view
                    VStack(spacing: 20) {
                        Image(systemName: "heart.slash")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        
                        Text("No Favorites Yet")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.primary)
                        
                        Text("Tap the heart icon on any park to add it to your favorites.")
                            .font(.body)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    // Favorites grid view
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(dataManager.favorites) { park in
                                NavigationLink(destination: ParkDetailView(park: park, dataManager: dataManager)) {
                                    ParkGridCell(park: park)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 8)
                    }
                }
            }
            .navigationTitle("Favorites")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    let dataManager = ParksDataManager()
    return FavoritesView(dataManager: dataManager)
}
