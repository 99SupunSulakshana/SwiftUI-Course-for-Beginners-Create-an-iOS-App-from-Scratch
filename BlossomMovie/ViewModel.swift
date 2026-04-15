//
//  ViewModel.swift
//  BlossomMovie
//
//  Created by S Sulakshana on 2026-04-04.
//

import Foundation

@Observable
class ViewModel {
    enum FetchStatus {
        case notSharted
        case fetching
        case success
        case failed(underlyingError: Error)
    }
    
    private(set)  var homeStatus: FetchStatus = .notSharted
    private(set) var videoIdStatus: FetchStatus = .notSharted
    private(set) var upcomingStatus: FetchStatus = .notSharted
    
    private let dataFetcher = DataFetcher()
    var trendingMovies: [TVShow] = []
    var trendingTV: [TVShow] = []
    var topRatedMoviess : [TVShow] = []
    var topRatedTV: [TVShow] = []
    var upcomingMovies: [TVShow]  = []
    var heroTitle = TVShow.previewTitles[0]
    var videoId = ""
    
    
    func getTvShows() async {
        homeStatus = .fetching
        if trendingMovies.isEmpty {
            do {
                async let tMovies = try await dataFetcher.fetchTitles(for: "movie", by: "trending")
                async let tTV = try await dataFetcher.fetchTitles(for: "tv", by: "trending")
                async let tRMoviess = try await dataFetcher.fetchTitles(for: "movie", by: "top_rated")
                async let tRTV = try await dataFetcher.fetchTitles(for: "tv", by: "top_rated")
                
                trendingMovies = try await tMovies
                trendingTV = try await  tTV
                topRatedMoviess = try await tRMoviess
                topRatedTV = try await tRTV
                if let title = trendingMovies.randomElement(){
                    heroTitle = title
                }
                homeStatus = .success
                
            } catch {
                print(error)
                homeStatus = .failed(underlyingError: error)
            }
        } else {
            homeStatus = .success
        }
    }
    
    func getVideoId(for title: String) async {
        videoIdStatus = .fetching
        do {
            videoId = try await dataFetcher.fetchVideoId(for: title)
            videoIdStatus = .success
        }catch {
            print(error)
            videoIdStatus = .failed(underlyingError: error)
        }
    }
    
    func getUpcomingMovies() async {
        upcomingStatus  = .fetching
        do {
            upcomingMovies = try await dataFetcher.fetchTitles(for: "movie", by: "upcoming")
            upcomingStatus = .success
        } catch {
            print(error)
            upcomingStatus = .failed(underlyingError: error)
        }
    }
}
