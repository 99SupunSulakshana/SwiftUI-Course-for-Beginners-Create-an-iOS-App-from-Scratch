//
//  BlossomMovieApp.swift
//  BlossomMovie
//
//  Created by S Sulakshana on 2026-03-28.
//

import SwiftUI
import SwiftData

@main
struct BlossomMovieApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: TVShow.self)
    }
}
