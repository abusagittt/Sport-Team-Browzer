//
//  Model.swift
//  Sports Team Browser
//
//  Created by arkhat on 28.03.2026.
//

import Foundation


// MARK: - Лиги
struct LeagueResponse: Codable {
    let leagues: [League]
}

struct League: Codable, Identifiable {
    let idLeague: String
    let strLeague: String
    let strSport: String
    let strLeagueBadge: String?
    
    var id: String { idLeague }
}

// MARK: - Команды
struct TeamsResponse: Codable {
    let teams: [Team]?
}

struct Team: Codable, Identifiable {
    let idTeam: String
    let strTeam: String
    let strTeamBadge: String?
    let strStadium: String?
    let strCountry: String?
    let intFormedYear: String?
    let strDescriptionEN: String?
    
    var id: String { idTeam }
}
