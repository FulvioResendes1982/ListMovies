//
//  MovieRowView.swift
//  ListMovies
//
//  Created by Fulvio Resendes on 05/06/25.
//

import SwiftUI

struct MovieRowView<T: MOVIE>: View {
    let movie: T

    var body: some View {
        HStack {
            AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w92\(movie.posterPath ?? "")")) { image in
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 60, height: 90)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            } placeholder: {
                Rectangle()
                    .fill(.gray.opacity(0.3))
                    .frame(width: 60, height: 90)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            VStack(alignment: .leading) {
                Text(movie.title)
                    .font(.headline)
                Text(movie.releaseDate.formatted(.dateTime.day().month().year()))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    MovieRowView(movie: Movie.sampleMovies[1])
        .modelContainer(for: Movie.self, inMemory: true)
}
