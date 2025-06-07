//
//  ErrorView.swift
//  ListMovies
//
//  Created by Fulvio Resendes on 05/06/25.
//

import SwiftUI

struct ErrorView: View {
    var message: String
    var action: () -> Void = {}
    var body: some View {
        ContentUnavailableView {
            Label("Ops, something went wrong", systemImage: "exclamationmark.triangle.fill")
        } description: {
            Text("Error: \(message)")
                .foregroundStyle(.red)
        } actions: {
            Button {
                action()
            } label: {
                Text("Try again")
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

#Preview {
    ErrorView(message: "Ops, something went wrong")
}
