//
//  ContentView.swift
//  aurora
//
//  Created by Lilian Hammache on 18/12/2025.
//

import SwiftUI

struct AICharacter: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let subtitle: String
    let colorA: Color
    let colorB: Color
    let rating: Double?
}

enum HomeSection: String, CaseIterable, Identifiable {
    case featured = "Featured AI"
    case trending = "Trending AI"
    case hub = "AI Crafting Hub"

    var id: String { rawValue }
}

// MARK: - Fake Data à remplacer

private let featuredAIs: [AICharacter] = [
    .init(name: "LYRA", subtitle: "Alexandre la chaudasse", colorA: .purple, colorB: .pink, rating: nil),
    .init(name: "NOVA", subtitle: "Alexandre la chaudasse", colorA: .blue, colorB: .cyan, rating: nil),
    .init(name: "CHLOE", subtitle: "Alexandre la chaudasse", colorA: .orange, colorB: .pink, rating: nil),
    .init(name: "AVA", subtitle: "Alexandre la chaudasse", colorA: .indigo, colorB: .purple, rating: nil)
]

private let trendingAIs: [AICharacter] = [
    .init(name: "FLO", subtitle: "Storyteller", colorA: .teal, colorB: .blue, rating: 4.8),
    .init(name: "TAS", subtitle: "Vision", colorA: .gray, colorB: .black, rating: 5.0),
    .init(name: "TAG", subtitle: "UI Mentor", colorA: .green, colorB: .teal, rating: 4.6),
    .init(name: "AL", subtitle: "Study Buddy", colorA: .pink, colorB: .purple, rating: 4.4)
]

private let hubCards: [AICharacter] = [
    .init(name: "AVA", subtitle: "Beginner’s Guide to AI Prompts", colorA: .indigo, colorB: .purple, rating: nil),
    .init(name: "MOON", subtitle: "Moonlight Tour", colorA: .cyan, colorB: .blue, rating: nil)
]

// MARK: - Main Tabs

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }

            PlaceholderView(title: "Conversation", icon: "bubble.left.and.bubble.right")
                .tabItem {
                    Image(systemName: "bubble.left.and.bubble.right")
                    Text("Conversation")
                }

            PlaceholderView(title: "Shop", icon: "bag")
                .tabItem {
                    Image(systemName: "bag")
                    Text("Shop")
                }

            PlaceholderView(title: "Profile", icon: "person")
                .tabItem {
                    Image(systemName: "person")
                    Text("Profile")
                }
        }
    }
}

// MARK: - Home Screen

struct HomeView: View {
    private let headerHeight: CGFloat = 150

    var body: some View {
        NavigationStack {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 18) {
                    HeaderView(height: headerHeight)

                    SectionHeader(title: "Featured AI")
                        .padding(.horizontal)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 14) {
                            ForEach(featuredAIs) { ai in
                                FeaturedCard(ai: ai)
                            }
                        }
                        .padding(.horizontal)
                    }

                    SectionHeader(title: "Trending AI")
                        .padding(.horizontal)

                    TrendingGrid(items: trendingAIs)
                        .padding(.horizontal)

                    SectionHeader(title: "AI Crafting Hub")
                        .padding(.horizontal)

                    HubRow(items: hubCards)
                        .padding(.horizontal)

                    Spacer(minLength: 24)
                }
                .padding(.top, 12)
            }
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Components

struct HeaderView: View {
    let height: CGFloat

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [Color(red: 64/255, green: 66/255, blue: 120/255), Color(red: 48/255, green: 55/255, blue: 92/255)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            HStack(spacing: 12) {
                AvatarBadge()

                VStack(alignment: .leading, spacing: 6) {
                    Text("Discover Your\nPerfect AI Companion")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(.white)
                        .lineLimit(2)

                    Text("Browse featured and trending AI")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.85))
                }

                Spacer()

                Button {
                    // later: open settings / notifications
                } label: {
                    Image(systemName: "slider.horizontal.3")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding(10)
                        .background(.white.opacity(0.15))
                        .clipShape(Circle())
                }
            }
            .padding(16)
        }
        .frame(height: height)
        .padding(.horizontal)
    }
}

struct AvatarBadge: View {
    var body: some View {
        ZStack {
            Circle()
                .fill(
                    LinearGradient(colors: [Color.pink.opacity(0.9), Color.purple.opacity(0.9)], startPoint: .topLeading, endPoint: .bottomTrailing)
                )
                .frame(width: 44, height: 44)

            Image(systemName: "sparkles")
                .font(.headline)
                .foregroundStyle(.white)
        }
        .overlay(
            Circle().strokeBorder(.white.opacity(0.35), lineWidth: 1)
        )
    }
}

struct SectionHeader: View {
    let title: String

    var body: some View {
        HStack {
            Text(title)
                .font(.headline)
                .foregroundStyle(.primary)
            Spacer()
        }
    }
}

struct FeaturedCard: View {
    let ai: AICharacter

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(
                    LinearGradient(colors: [ai.colorA, ai.colorB], startPoint: .topLeading, endPoint: .bottomTrailing)
                )
                .frame(width: 140, height: 96)
                .overlay(alignment: .bottomLeading) {
                    HStack(spacing: 8) {
                        Circle()
                            .fill(.white.opacity(0.25))
                            .frame(width: 30, height: 30)
                            .overlay(
                                Text(String(ai.name.prefix(1)))
                                    .font(.headline)
                                    .foregroundStyle(.white)
                            )

                        Text(ai.name)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.white)

                        Spacer()
                    }
                    .padding(10)
                }

            Text(ai.name)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.primary)
                .lineLimit(1)

            Text(ai.subtitle)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(1)
        }
        .padding(12)
        .frame(width: 160)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 6)
    }
}

struct TrendingGrid: View {
    let items: [AICharacter]

    private let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14)
    ]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 14) {
            ForEach(items) { ai in
                TrendingCard(ai: ai)
            }
        }
    }
}

struct TrendingCard: View {
    let ai: AICharacter

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(
                    LinearGradient(colors: [ai.colorA, ai.colorB], startPoint: .topLeading, endPoint: .bottomTrailing)
                )
                .frame(height: 92)
                .overlay {
                    HStack {
                        Spacer()
                        Text(String(ai.name.prefix(1)))
                            .font(.title3.weight(.bold))
                            .foregroundStyle(.white)
                            .padding(10)
                            .background(.white.opacity(0.18))
                            .clipShape(Circle())
                        Spacer()
                    }
                }

            Text(ai.name)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.primary)
                .lineLimit(1)

            HStack(spacing: 6) {
                if let rating = ai.rating {
                    Image(systemName: "star.fill")
                        .font(.caption)
                        .foregroundStyle(.yellow)
                    Text(String(format: "%.1f", rating))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                } else {
                    Text(ai.subtitle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
            }
        }
        .padding(12)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 6)
    }
}

struct HubRow: View {
    let items: [AICharacter]

    private let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14)
    ]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 14) {
            ForEach(items) { card in
                HubCard(card: card)
            }
        }
    }
}

struct HubCard: View {
    let card: AICharacter

    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(
                    LinearGradient(colors: [card.colorA, card.colorB], startPoint: .topLeading, endPoint: .bottomTrailing)
                )
                .frame(width: 80, height: 80)
                .overlay {
                    Text(String(card.name.prefix(1)))
                        .font(.title2.weight(.bold))
                        .foregroundStyle(.white)
                }

            VStack(alignment: .leading, spacing: 6) {
                Text(card.subtitle)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)
                    .lineLimit(2)

                Text("Tap to explore")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 6)
    }
}

// MARK: - tabs

struct PlaceholderView: View {
    let title: String
    let icon: String

    var body: some View {
        NavigationStack {
            VStack(spacing: 14) {
                Image(systemName: icon)
                    .font(.system(size: 44, weight: .semibold))
                Text(title)
                    .font(.title3.weight(.semibold))
                Text("Coming soon")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationTitle(title)
        }
    }
}

#Preview {
    ContentView()
}
