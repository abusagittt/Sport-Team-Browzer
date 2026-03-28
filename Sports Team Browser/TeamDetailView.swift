//
//  TeamDetailView.swift
//  Sports Team Browser
//
//  Created by arkhat on 28.03.2026.
//

import Foundation

import SwiftUI

struct TeamDetailView: View {
    let team: Team
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // Логотип команды
                AsyncImage(url: URL(string: team.strTeamBadge ?? "")) { phase in
                    switch phase {
                    case .success(let img):
                        img.resizable().scaledToFit()
                            .frame(height: 150)
                    default:
                        Image(systemName: "shield.fill")
                            .resizable().scaledToFit()
                            .frame(height: 150)
                            .foregroundStyle(.blue)
                    }
                }
                
                // Инфо карточки
                VStack(spacing: 12) {
                    InfoCard(icon: "mappin.circle.fill",
                             title: "Страна",
                             value: team.strCountry ?? "—",
                             color: .red)
                    
                    InfoCard(icon: "building.2.fill",
                             title: "Стадион",
                             value: team.strStadium ?? "—",
                             color: .green)
                    
                    InfoCard(icon: "calendar",
                             title: "Основан",
                             value: team.intFormedYear ?? "—",
                             color: .orange)
                }
                .padding(.horizontal)
                
                // Описание
                if let desc = team.strDescriptionEN, !desc.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("О клубе")
                            .font(.title2)
                            .bold()
                        Text(desc)
                            .font(.body)
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding(.horizontal)
                }
            }
            .padding(.vertical)
        }
        .navigationTitle(team.strTeam)
        .navigationBarTitleDisplayMode(.large)
    }
}

// MARK: - Карточка с инфо
struct InfoCard: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .foregroundStyle(color)
                .font(.title2)
                .frame(width: 36)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(value)
                    .font(.body)
                    .bold()
            }
            
            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}
