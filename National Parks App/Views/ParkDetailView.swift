//
//  ParkDetailView.swift
//  National Parks App
//
//  Created by Mert on 9/17/25.
//

import SwiftUI

struct ParkDetailView: View {
    let park: CatalogItem
    @ObservedObject var dataManager: ParksDataManager
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Large park image
                Image(systemName: "mountain.2.fill")
                    .font(.system(size: 120))
                    .foregroundColor(.blue)
                    .frame(maxWidth: .infinity)
                    .frame(height: 250)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(16)
                    .padding(.horizontal, 16)
                
                VStack(alignment: .leading, spacing: 16) {
                    // Park title
                    Text(park.title)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                    
                    // Park subtitle
                    Text(park.subtitle)
                        .font(.title2)
                        .foregroundColor(.secondary)
                    
                    // Favorite button
                    Button(action: {
                        dataManager.toggleFavorite(for: park)
                    }) {
                        HStack {
                            Image(systemName: park.isFavorite ? "heart.fill" : "heart")
                                .foregroundColor(park.isFavorite ? .red : .gray)
                            Text(park.isFavorite ? "Remove from Favorites" : "Add to Favorites")
                                .foregroundColor(park.isFavorite ? .red : .blue)
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 12)
                        .background(
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(park.isFavorite ? Color.red : Color.blue, lineWidth: 2)
                        )
                    }
                    
                    Divider()
                    
                    // Park details
                    Text("About")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    Text(park.details)
                        .font(.body)
                        .lineSpacing(4)
                        .foregroundColor(.primary)
                }
                .padding(.horizontal, 16)
            }
        }
        .navigationTitle(park.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    let dataManager = ParksDataManager()
    let samplePark = CatalogItem(
        id: "1",
        title: "Yellowstone National Park",
        subtitle: "Wyoming, Montana, Idaho",
        details: "Yellowstone National Park is America's first national park. It spans 2.2 million acres across Wyoming, Montana, and Idaho, featuring geysers, hot springs, and diverse wildlife including bison, bears, and wolves.",
        imageName: "yellowstone",
        isFavorite: false
    )
    
    return NavigationView {
        ParkDetailView(park: samplePark, dataManager: dataManager)
    }
}
