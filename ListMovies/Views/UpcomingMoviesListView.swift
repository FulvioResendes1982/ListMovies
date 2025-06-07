//
//  UpcomingMoviesListView.swift
//  ListMovies
//
//  Created by Fulvio Resendes on 05/06/25.
//

import SwiftUI
import SwiftData

struct UpcomingMoviesListView: View {
    @Environment(\.isPreview) var isPreview: Bool
    @Environment(\.modelContext) private var modelContext
    
    @Query(sort: \UpcomingMovie.releaseDate) private var movies: [UpcomingMovie]

    @State private var isLoading = false
    @State private var errorMessage: String?

    private let movieService = MovieService()
    
    var body: some View {
        NavigationStack {
            List {
                if isLoading {
                    ProgressView("Loading movies...")
                        .frame(maxWidth: .infinity)
                } else if let errorMessage {
                    ErrorView(message: errorMessage) {
                        Task {
                            await fetchAndCacheUpcomingMovies()
                        }
                    }
                } else {
                    ForEach(movies) { movie in
                        NavigationLink {
                            MovieDetailView(movie: movie)
                        } label: {
                            MovieRowView(movie: movie)
                        }
                    }
                }
            }
            .navigationTitle("Upcoming Movies")
            .navigationBarTitleDisplayMode(.inline)
        }
        .task {
            if !isPreview {
                await fetchAndCacheUpcomingMovies()
            }
        }
    }
    
    private func fetchAndCacheUpcomingMovies() async {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil

        do {
            let fetchedMovies = try await movieService.fetchMovies(from: .upcoming)
            // Clear existing movies to avoid duplicates
            try modelContext.delete(model: UpcomingMovie.self)
            // Save new movies to SwiftData
            for movie in fetchedMovies {
                modelContext.insert(movie as! UpcomingMovie)
            }
            try modelContext.save()
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}

////all the previews below will only work if the isPreview variable is setted

///this will fetch the movies
//#Preview {
//    UpcomingMoviesListView()
//        .modelContainer(for: UpcomingMovie.self, inMemory: true)
//}

///mocked movies
#Preview {
    let preview = Preview(UpcomingMovie.self)
    preview.addExamples(UpcomingMovie.sampleUpComingMovies)
    return UpcomingMoviesListView()
        .modelContainer(preview.container)
}
