//
//  ContentView.swift
//  ListMovies
//
//  Created by Fulvio Resendes on 30/05/25.
//

import SwiftUI
import SwiftData

struct MovieListView: View {
    @Environment(\.isPreview) var isPreview: Bool
    @Environment(\.modelContext) private var modelContext

    @Query(sort: \Movie.title) private var movies: [Movie]
    @Query(filter: Movie.thisMonthMovies())
        private var moviesOfMonth: [Movie]

    @State private var isLoading = false
    @State private var errorMessage: String?
    @State private var isCurrentMonthListShown = false
    @State private var isUpcomingListShown = false
    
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
                            await fetchAndCacheMovies()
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
            .navigationTitle("Popular Movies")
            .task {
                if !isPreview {
                    await fetchAndCacheMovies()
                }
            }
            .refreshable {
                if !isPreview {
                    await fetchAndCacheMovies()
                }
            }
            .toolbar {
                ToolbarItemGroup {
                    Button {
                        isCurrentMonthListShown.toggle()
                    } label: {
                        VStack {
                            Image(systemName: "list.and.film")
                            Text("\(Date().formatted(.dateTime.month()))")
                        }
                    }
                    .disabled(moviesOfMonth.isEmpty)
                    .popover(isPresented: $isCurrentMonthListShown) {
                        ListMovieOfCurrentMonthView()
                    }
                    
                    Button {
                        isUpcomingListShown.toggle()
                    } label: {
                        VStack {
                            Image(systemName: "calendar")
                            Text("Upcoming")
                        }
                    }
                    .popover(isPresented: $isUpcomingListShown) {
                        UpcomingMoviesListView()
                    }
                }
            }
        }
    }

    private func fetchAndCacheMovies() async {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil

        do {
            let fetchedMovies = try await movieService.fetchMovies(from: .popular)
//            let fetchedMovies = try await movieService.fetchMovies(from: .noexist)
            
            // Clear existing movies to avoid duplicates
            try modelContext.delete(model: Movie.self)
            // Save new movies to SwiftData
            for movie in fetchedMovies {
                modelContext.insert(movie as! Movie)
            }
            try modelContext.save()
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}

// MARK: - Preview

///fetch the movies from real API
//#Preview {
//    MovieListView()
//        .modelContainer(for: Movie.self, inMemory: true)
//}

#Preview {
    let preview = Preview(Movie.self)
    preview.addExamples(Movie.sampleMovies)
    return MovieListView()
        .modelContainer(preview.container)
}
