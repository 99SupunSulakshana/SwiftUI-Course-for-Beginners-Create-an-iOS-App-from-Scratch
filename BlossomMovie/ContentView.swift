//
//  ContentView.swift
//  BlossomMovie
//
//  Created by S Sulakshana on 2026-03-28.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView{
            Tab(Constants.homeString, systemImage: Constants.homeIconString){
                HomeView()
            }
            Tab(Constants.upcommingString, systemImage: Constants.upcommingIconString){
                UpcomingView()
            }
            Tab(Constants.searchString, systemImage: Constants.searchIconString){
                SearchView()
            }
            Tab(Constants.downloadString, systemImage: Constants.downloadIconString){
                DownloadView()
            }
        }
    }
}

#Preview {
    ContentView()
}
