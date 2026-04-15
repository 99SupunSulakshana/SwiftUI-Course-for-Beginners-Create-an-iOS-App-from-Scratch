//
//  VerticalListView.swift
//  BlossomMovie
//
//  Created by S Sulakshana on 2026-04-11.
//

import SwiftUI

struct VerticalListView: View {
    var titles: [TVShow]
    let canDelete: Bool
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        NavigationStack {
            List(titles){ title in
                NavigationLink {
                    DetailViewScreen(title: title)
                } label: {
                    AsyncImage(url: URL(string: title.posterPath ?? "")){ image in
                        HStack {
                            image
                                .resizable()
                                .scaledToFit()
                                .clipShape(.rect(cornerRadius: 10))
                                .padding(5)
                            
                            Text((title.title ?? title.originalName) ?? "")
                                .font(.system(size: 14))
                                .bold()
                        }
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(height: 150)
                }
                .swipeActions(edge: .leading){
                    if canDelete {
                        Button {
                            modelContext.delete(title)
                            try? modelContext.save()
                        } label: {
                            Image(systemName: "trash")
                                .tint(.red)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    VerticalListView(titles: TVShow.previewTitles, canDelete: true)
}
