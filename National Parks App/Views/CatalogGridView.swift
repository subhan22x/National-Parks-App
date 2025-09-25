//
//  CatalogGridView.swift
//  National Parks App
//
//  Created by Mert on 9/17/25.
//

import SwiftUI

struct CatalogGridView: View {
    @ObservedObject var dataManager: ParksDataManager
    @State private var searchText = ""
    
    // Grid layout configuration
    private let columns = [
        GridItem(.adaptive(minimum: 160), spacing: 16)
    ]
    
    // Computed property for filtered parks
    private var filteredParks: [CatalogItem] {
        if searchText.isEmpty {
            return dataManager.parks
        } else {
            return dataManager.parks.filter { park in
                park.title.localizedCaseInsensitiveContains(searchText) ||
                park.subtitle.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Search bar
                SearchBar(text: $searchText)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                
                // Results count
                if !searchText.isEmpty {
                    HStack {
                        Text("\(filteredParks.count) result\(filteredParks.count == 1 ? "" : "s")")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 4)
                }
                
                // Parks grid
                if filteredParks.isEmpty && !searchText.isEmpty {
                    // No results found
                    VStack(spacing: 20) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 50))
                            .foregroundColor(.gray)
                        
                        Text("No Results Found")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.primary)
                        
                        Text("Try searching for a different park name or location.")
                            .font(.body)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(filteredParks) { park in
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
            .navigationTitle("Parks")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct ParkGridCell: View {
    let park: CatalogItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Park image placeholder (using SF Symbol for demo)
            Image(systemName: "mountain.2.fill")
                .font(.system(size: 60))
                .foregroundColor(.blue)
                .frame(maxWidth: .infinity)
                .frame(height: 120)
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)
            
            // Park title - supports two lines
            Text(park.title)
                .font(.headline)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .foregroundColor(.primary)
            
            // Park subtitle
            Text(park.subtitle)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .lineLimit(1)
            
            Spacer(minLength: 4)
        }
        .padding(12)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}

#Preview {
    let dataManager = ParksDataManager()
    return CatalogGridView(dataManager: dataManager)
}
