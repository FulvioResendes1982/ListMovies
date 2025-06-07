//
//  ListMoviesApp.swift
//  ListMovies
//
//  Created by Fulvio Resendes on 30/05/25.
//

import SwiftUI

private struct IsPreviewEnvironmentKey: EnvironmentKey {
    static let defaultValue: Bool = ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1"
}

extension EnvironmentValues {
    var isPreview: Bool {
        get { self[IsPreviewEnvironmentKey.self] }
        set { self[IsPreviewEnvironmentKey.self] = newValue }
    }
}

@main
struct ListMoviesApp: App {
    var body: some Scene {
        WindowGroup {
            MovieListView()
        }
        .modelContainer(for: [Movie.self, UpcomingMovie.self])
    }
}
