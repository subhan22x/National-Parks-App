//
//  AboutView.swift
//  National Parks App
//
//  Created by Mert on 9/17/25.
//

import SwiftUI

struct AboutView: View {
    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Spacer()
                
                // App icon
                Image(systemName: "leaf.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.green)
                    .padding(.bottom, 10)
                
                // App title
                Text("National Parks Catalog")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                
                // App description
                VStack(spacing: 16) {
                    Text("Discover America's Natural Treasures")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                    
                    Text("Explore the beauty and wonder of America's national parks. Browse through detailed information about each park, learn about their unique features, and save your favorites for future reference.")
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                        .padding(.horizontal, 20)
                }
                
                Spacer()
                
                // Attribution section
                VStack(spacing: 12) {
                    Divider()
                        .padding(.horizontal, 40)
                    
                    Text("Attribution")
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text("Park information and descriptions are based on publicly available data from the National Park Service.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 20)
                    
                    Text("App developed for educational purposes.")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
            }
            .padding(.vertical, 40)
            .navigationTitle("About")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    AboutView()
}


