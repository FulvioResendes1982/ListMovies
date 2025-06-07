//
//  MOVIE.swift
//  ListMovies
//
//  Created by Fulvio Resendes on 05/06/25.
//
import Foundation

protocol MOVIE: Identifiable, Hashable {
    var id: Int { get }
    var title: String { get }
    var overview: String { get }
    var posterPath: String? { get }
    var releaseDate: Date { get }
}
