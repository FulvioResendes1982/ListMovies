//
//  MovieSamples.swift
//  ListMovies
//
//  Created by Fulvio Resendes on 06/06/25.
//
import Foundation

extension Movie {
    static var sampleMovies: [Movie] {
        [
            Movie(
                id: 101,
                title: "Avatar (Mock)",
                overview: "Avatar is the story of Jake Sully, a paraplegic marine, who replaces his brother on a secret mission to infiltrate the Na' vi, the colony of beings that sit on the planet of Pandora, where there is a precious ore, that sells at a ridiculous amount.",
                posterPath: "/avatar.jpg",
                releaseDate: Date()
            ),
            Movie(
                id: 102,
                title: "Gladiador (Mock)",
                overview: "A former Roman General sets out to exact vengeance against the corrupt emperor who murdered his family and sent him into slavery. A former Roman General sets out to exact vengeance against the corrupt emperor who murdered his family and sent him into slavery",
                posterPath: "/gladiator.jpg",
                releaseDate: Date()
            ),
            Movie(
                id: 103,
                title: "I Robot (Mock)",
                overview: "It's 2035, robots are everywhere in people's lives. Chicago Police Detective Del Spooner (Will Smith) is not a fan of robots due to something that happened in the past. He's sent to investigate the murder of Dr. Alfred Lanning (James Cromwell) the top robot scientist at U.S. Robotics.",
                posterPath: "/irobot.jpg",
                releaseDate: Date()
            )
        ]
    }
}


extension UpcomingMovie {
    static var sampleUpComingMovies: [UpcomingMovie] {
        [
            UpcomingMovie(
                id: 201,
                title: "O Senhor dos Anéis (Mock)",
                overview: "A jornada da Sociedade do Anel.",
                posterPath: "/lotr.jpg",
                releaseDate: Date()
            ),
            UpcomingMovie(
                id: 202,
                title: "Interestelar (Mock)",
                overview: "Uma equipe de exploradores viaja através de um buraco de minhoca.",
                posterPath: "/interstellar.jpg",
                releaseDate: Date()
            ),
            UpcomingMovie(
                id: 203,
                title: "A Origem (Mock)",
                overview: "Um ladrão que rouba segredos corporativos usando tecnologia de compartilhamento de sonhos.",
                posterPath: "/inception.jpg",
                releaseDate: Date()
            )
        ]
    }
}
