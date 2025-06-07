//
//  UpcomingMovie.swift
//  ListMovies
//
//  Created by Fulvio Resendes on 05/06/25.
//
import Foundation
import SwiftData

@Model
class UpcomingMovie: MOVIE {
    var id: Int
    var title: String
    var overview: String
    var posterPath: String?
    var releaseDate: Date
    
    init(id: Int, title: String, overview: String, posterPath: String?, releaseDate: Date?) {
        self.id = id
        self.title = title
        self.overview = overview
        self.posterPath = posterPath
        self.releaseDate = releaseDate ?? Date()
    }
}
