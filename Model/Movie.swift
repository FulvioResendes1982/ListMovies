//
//  Movie.swift
//  ListMovies
//
//  Created by Fulvio Resendes on 05/06/25.
//
import Foundation
import SwiftData

@Model
class Movie: MOVIE {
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
    
    static func thisMonthMovies() -> Predicate<Movie> {
        let calendar = Calendar.current
        let today = Date()

        guard let startOfCurrentMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: today)) else {
            print("Error: Could not determine the start of the current month.")
            let now = Date.now
            return #Predicate<Movie> { $0.releaseDate > now }
        }

        guard let startOfNextMonth = calendar.date(byAdding: .month, value: 1, to: startOfCurrentMonth) else {
            print("Error: Could not determine the start of the next month.")
            let now = Date.now
            return #Predicate<Movie> { $0.releaseDate > now }
        }

        let moviePredicate = #Predicate<Movie> { movie in
            movie.releaseDate >= startOfCurrentMonth &&
            movie.releaseDate < startOfNextMonth
        }
        return moviePredicate
    }
}
