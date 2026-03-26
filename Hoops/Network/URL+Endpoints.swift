//
//  URL+Endpoints.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 3.01.2026.
//

import Foundation

extension URL {
    struct Game {
        static func get(gameId id: String) -> URL? {
            URL(string: "\(BaseURL.shared)/games/\(id)")
//            Bundle.main.url(forResource: "game", withExtension: "json")
        }
    }

    struct Stats {
        static func get() -> URL? {
            URL(string: "\(BaseURL.shared)/stats")
//            Bundle.main.url(forResource: "stats", withExtension: "json")
        }
    }

    struct Schedule {
        static func get() -> URL? {
            URL(string: "\(BaseURL.shared)/schedule")
//            Bundle.main.url(forResource: "schedule", withExtension: "json")
        }
    }

    struct Standings {
        static func get() -> URL? {
            URL(string: "\(BaseURL.shared)/standings")
//            Bundle.main.url(forResource: "standings", withExtension: "json")
        }
    }

    struct Scoreboard {
        static func get() -> URL? {
            URL(string: "\(BaseURL.shared)/scoreboard")
//            Bundle.main.url(forResource: "scoreboard", withExtension: "json")
        }
    }

    struct Team {
        static func get(teamId id: String) -> URL? {
            URL(string: "\(BaseURL.shared)/teams/\(id)")
//            Bundle.main.url(forResource: "team", withExtension: "json")
        }
    }

    struct Player {
        static func get(playerId id: String) -> URL? {
            URL(string: "\(BaseURL.shared)/players/\(id)")
//            Bundle.main.url(forResource: "player_details", withExtension: "json")
        }
    }
}
