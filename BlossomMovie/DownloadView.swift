//
//  DownloadView.swift
//  BlossomMovie
//
//  Created by S Sulakshana on 2026-04-15.
//

import SwiftUI
import SwiftData

struct DownloadView: View {
    @Query(sort: \TVShow.title) var savedTitles: [TVShow]
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        NavigationStack {
            if savedTitles.isEmpty {
                Text("No Downloads")
                    .padding()
                    .font(.title3)
                    .bold()
            } else {
                VerticalListView(titles: savedTitles, canDelete: true)
            }
        }
    }
}

//#Preview {
//    DownloadView()
//}
