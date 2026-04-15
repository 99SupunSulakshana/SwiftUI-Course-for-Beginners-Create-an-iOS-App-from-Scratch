//
//  Title.swift
//  BlossomMovie
//
//  Created by S Sulakshana on 2026-03-29.
//

import SwiftData
import Foundation

struct TMDBAPIObject: Codable {
    var page: Int?
    var results: [TVShow] = []
    var totalPages: Int?
    var totalResults: Int?
}

@Model
class TVShow: Codable, Identifiable, Hashable {
    @Attribute(.unique) var id: Int?
        var name: String?
        var title: String?
        var originalName: String?
        var overview: String?
        var posterPath: String?
        var backdropPath: String?
        var mediaType: String?
        var originalLanguage: String?
        var genreIds: [Int]?
        var popularity: Double?
        var firstAirDate: String?
        var voteAverage: Double?
        var voteCount: Int?
        var originCountry: [String]?

    init(id: Int, name: String, title: String, originalName: String, overview: String, posterPath: String? = nil, backdropPath: String?, mediaType: String?, originalLanguage: String, genreIds: [Int], popularity: Double, firstAirDate: String?, voteAverage: Double, voteCount: Int, originCountry: [String]) {
        self.id = id
        self.name = name
        self.title = title
        self.originalName = originalName
        self.overview = overview
        self.posterPath = posterPath
        self.backdropPath = backdropPath
        self.mediaType = mediaType
        self.originalLanguage = originalLanguage
        self.genreIds = genreIds
        self.popularity = popularity
        self.firstAirDate = firstAirDate
        self.voteAverage = voteAverage
        self.voteCount = voteCount
        self.originCountry = originCountry
    }
    
    enum CodingKeys: String, CodingKey {
        case id, name, title, overview, popularity
        case originalName
        case posterPath
        case backdropPath
        case mediaType
        case originalLanguage
        case genreIds
        case firstAirDate
        case voteAverage
        case voteCount
        case originCountry
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.decodeIfPresent(Int.self, forKey: .id)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.title = try container.decodeIfPresent(String.self, forKey: .title)
        self.originalName = try container.decodeIfPresent(String.self, forKey: .originalName)
        self.overview = try container.decodeIfPresent(String.self, forKey: .overview)
        self.posterPath = try container.decodeIfPresent(String.self, forKey: .posterPath)
        self.backdropPath = try container.decodeIfPresent(String.self, forKey: .backdropPath)
        self.mediaType = try container.decodeIfPresent(String.self, forKey: .mediaType)
        self.originalLanguage = try container.decodeIfPresent(String.self, forKey: .originalLanguage)
        self.genreIds = try container.decodeIfPresent([Int].self, forKey: .genreIds)
        self.popularity = try container.decodeIfPresent(Double.self, forKey: .popularity)
        self.firstAirDate = try container.decodeIfPresent(String.self, forKey: .firstAirDate)
        self.voteAverage = try container.decodeIfPresent(Double.self, forKey: .voteAverage)
        self.voteCount = try container.decodeIfPresent(Int.self, forKey: .voteCount)
        self.originCountry = try container.decodeIfPresent([String].self, forKey: .originCountry)
    }
    
    func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(id, forKey: .id)
            try container.encode(name, forKey: .name)
            try container.encode(title, forKey: .title)
            try container.encode(originalName, forKey: .originalName)
            try container.encode(overview, forKey: .overview)
            try container.encode(posterPath, forKey: .posterPath)
            try container.encode(backdropPath, forKey: .backdropPath)
            try container.encode(mediaType, forKey: .mediaType)
            try container.encode(originalLanguage, forKey: .originalLanguage)
            try container.encode(genreIds, forKey: .genreIds)
            try container.encode(popularity, forKey: .popularity)
            try container.encode(firstAirDate, forKey: .firstAirDate)
            try container.encode(voteAverage, forKey: .voteAverage)
            try container.encode(voteCount, forKey: .voteCount)
            try container.encode(originCountry, forKey: .originCountry)
        }

    
    // Helper to get the full image URL
    var posterURL: URL? {
        guard let path = posterPath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w500\(path)")
    }
    
    static var previewTitles = [
        TVShow(
                id: 1,
                name: "Breaking Bad",
                title: "",
                originalName: "Breaking Bad",
                overview: "A high school chemistry teacher diagnosed with inoperable lung cancer turns to manufacturing and selling methamphetamine in order to secure his family's future.",
                posterPath: Constants.testTitleURL,
                backdropPath: "/9fa9oCcCc9ST9u97GV3YpS1p3p.jpg",
                mediaType: "tv",
                originalLanguage: "en",
                genreIds: [18, 80],
                popularity: 432.15,
                firstAirDate: "2008-01-20",
                voteAverage: 9.5,
                voteCount: 12000,
                originCountry: ["US"]
            ),
            TVShow(
                id: 2,
                name: "Stranger Things",
                title: "",
                originalName: "Stranger Things",
                overview: "When a young boy vanishes, a small town uncovers a mystery involving secret experiments, terrifying supernatural forces and one strange little girl.",
                posterPath: Constants.testTitleURL2,
                backdropPath: "/56v2Kj0uL9pRsBnS667C5pxUu6P.jpg",
                mediaType: "tv",
                originalLanguage: "en",
                genreIds: [18, 10765, 9648],
                popularity: 320.40,
                firstAirDate: "2016-07-15",
                voteAverage: 8.6,
                voteCount: 15000,
                originCountry: ["US"]
            ),
            TVShow(
                id: 3,
                name: "The Last of Us",
                title: "",
                originalName: "The Last of Us",
                overview: "Twenty years after modern civilization has been destroyed, Joel, a hardened survivor, is hired to smuggle Ellie, a 14-year-old girl, out of an oppressive quarantine zone.",
                posterPath: Constants.testTitleURL3,
                backdropPath: "/uDgyAhy5DUBmSya6Ipa0ZbfR4iC.jpg",
                mediaType: "tv",
                originalLanguage: "en",
                genreIds: [18],
                popularity: 285.90,
                firstAirDate: "2023-01-15",
                voteAverage: 8.7,
                voteCount: 4500,
                originCountry: ["US"]
            )
    ]
}
