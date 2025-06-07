//
//  MovieDetailView.swift
//  ListMovies
//
//  Created by Fulvio Resendes on 05/06/25.
//

import SwiftUI

struct MovieDetailView<T: MOVIE>: View {
    @Environment(\.modelContext) private var modelContext
    let movie: T

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(movie.posterPath ?? "")")) { image in
                    image
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                } placeholder: {
                    Rectangle()
                        .fill(.gray.opacity(0.3))
                        .frame(height: 300)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                Text(movie.title)
                    .font(.title)
                    .bold()

                Text("Release Date: \(movie.releaseDate.formatted(.dateTime.day().month().year()))")
                    
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text("Overview")
                    .font(.headline)
                Text(movie.overview)
                    .font(.body)

                Spacer()
            }
            .padding()
        }
        .navigationTitle(movie.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    MovieDetailView(movie: Movie.sampleMovies[1])
        .modelContainer(for: Movie.self, inMemory: true)
}
