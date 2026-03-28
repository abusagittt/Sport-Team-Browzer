//
//  NetworkManager.swift
//  Sports Team Browser
//
//  Created by arkhat on 28.03.2026.
//

import Foundation

class NetworkManager: ObservableObject {
    static let shared = NetworkManager()
    let baseURL = "https://www.thesportsdb.com/api/v1/json/3"
    
    // Загрузка всех футбольных лиг
    func fetchLeagues(completion: @escaping ([League]) -> Void) {
        guard let url = URL(string: "\(baseURL)/all_leagues.php") else { return }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            guard let data = data, error == nil else { return }
            do {
                let decoded = try JSONDecoder().decode(LeagueResponse.self, from: data)
                // Фильтруем только футбол
                let football = decoded.leagues.filter { $0.strSport == "Soccer" }
                DispatchQueue.main.async {
                    completion(football)
                }
            } catch {
                print("Ошибка лиг: \(error)")
            }
        }.resume()
    }
    
    // Загрузка команд по названию лиги
    func fetchTeams(league: String, completion: @escaping ([Team]) -> Void) {
        let encoded = league.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        guard let url = URL(string: "\(baseURL)/search_all_teams.php?l=\(encoded)") else { return }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            guard let data = data, error == nil else { return }
            do {
                let decoded = try JSONDecoder().decode(TeamsResponse.self, from: data)
                DispatchQueue.main.async {
                    completion(decoded.teams ?? [])
                }
            } catch {
                print("Ошибка команд: \(error)")
            }
        }.resume()
    }
}
