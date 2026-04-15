//
//  YoutubeSearchResponse.swift
//  BlossomMovie
//
//  Created by S Sulakshana on 2026-04-11.
//

import Foundation

struct YoutubeSearchResponse: Codable {
    let items: [ItemProperties]?
}

struct ItemProperties: Codable {
    let id: IdProperties?
}

struct IdProperties: Codable {
    let videoId: String?
}
