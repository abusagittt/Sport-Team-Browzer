//
//  ContentView.swift
//  Sports Team Browser
//
//  Created by arkhat on 28.03.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var leagues: [League] = []
    @State private var isLoading = true
    @State private var searchText = ""
    
    var filtered: [League] {
        if searchText.isEmpty { return leagues }
        return leagues.filter { $0.strLeague.localizedCaseInsensitiveContains(searchText) }
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if isLoading {
                    ProgressView("Загрузка лиг...")
                } else {
                    List(filtered) { league in
                        NavigationLink(destination: TeamsView(league: league)) {
                            LeagueRow(league: league)
                        }
                    }
                    .searchable(text: $searchText, prompt: "Поиск лиги")
                }
            }
            .navigationTitle("⚽️ Лиги")
            .onAppear { loadLeagues() }
        }
    }
    
    func loadLeagues() {
        NetworkManager.shared.fetchLeagues { result in
            self.leagues = result
            self.isLoading = false
        }
    }
}

// MARK: - Строка лиги
struct LeagueRow: View {
    let league: League
    
    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: league.strLeagueBadge ?? "")) { phase in
                switch phase {
                case .success(let img):
                    img.resizable().scaledToFit()
                        .frame(width: 40, height: 40)
                default:
                    Image(systemName: "trophy.fill")
                        .foregroundStyle(.yellow)
                        .frame(width: 40, height: 40)
                }
            }
            
            Text(league.strLeague)
                .font(.headline)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ContentView()
}

}
