//
//  ListMovieOfCurrentMonthView.swift
//  ListMovies
//
//  Created by Fulvio Resendes on 05/06/25.
//

import SwiftUI
import SwiftData

struct ListMovieOfCurrentMonthView: View {
    @Query(filter: Movie.thisMonthMovies(), sort: \Movie.releaseDate)
        private var moviesOfMonth: [Movie]
    @State private var isLoading = false
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            List {
                if isLoading {
                    ProgressView("Loading movies...")
                        .frame(maxWidth: .infinity)
                } else if let errorMessage {
                    ContentUnavailableView {
                        Label("Ops, something went wrong", systemImage: "exclamationmark.triangle.fill")
                    } description: {
                        Text("Error: \(errorMessage)")
                            .foregroundStyle(.red)
                    }
                } else {
                    ForEach(moviesOfMonth) { movie in
                        NavigationLink {
                            MovieDetailView(movie: movie)
                        } label: {
                            MovieRowView(movie: movie)
                        }
                    }
                }
            }
            .navigationTitle("Popular Movies of \(moviesOfMonth.first?.releaseDate.formatted(.dateTime.month(.wide)) ?? "")")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    let preview = Preview(Movie.self)
    preview.addExamples(Movie.sampleMovies)
    return ListMovieOfCurrentMonthView()
        .modelContainer(preview.container)
}
