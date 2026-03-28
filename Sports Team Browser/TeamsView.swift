//
//  TeamsView.swift
//  Sports Team Browser
//
//  Created by arkhat on 28.03.2026.
//

import Foundation
import SwiftUI

struct TeamsView: View {
    let league: League
    @State private var teams: [Team] = []
    @State private var isLoading = true
    
    var body: some View {
        Group {
            if isLoading {
                ProgressView("Загрузка команд...")
            } else if teams.isEmpty {
                ContentUnavailableView(
                    "Команды не найдены",
                    systemImage: "person.3.fill"
                )
            } else {
                List(teams) { team in
                    NavigationLink(destination: TeamDetailView(team: team)) {
                        TeamRow(team: team)
                    }
                }
            }
        }
        .navigationTitle(league.strLeague)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { loadTeams() }
    }
    
    func loadTeams() {
        NetworkManager.shared.fetchTeams(league: league.strLeague) { result in
            self.teams = result
            self.isLoading = false
        }
    }
}

// MARK: - Строка команды
struct TeamRow: View {
    let team: Team
    
    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: team.strTeamBadge ?? "")) { phase in
                switch phase {
                case .success(let img):
                    img.resizable().scaledToFit()
                        .frame(width: 44, height: 44)
                default:
                    Image(systemName: "shield.fill")
                        .foregroundStyle(.blue)
                        .frame(width: 44, height: 44)
                }
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(team.strTeam)
                    .font(.headline)
                if let country = team.strCountry {
                    Text(country)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(.vertical, 4)
    }
}
