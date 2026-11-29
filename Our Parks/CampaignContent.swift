//
//  CampaignContent.swift
//  Our Parks
//
//  Created by Codex on 4/6/26.
//

import SwiftUI

struct CampaignContent {
    let title: String
    let subtitle: String
    let mission: String
    let featuredParks: [ParkFeature]
    let directoryParks: [ParkDirectoryEntry]
    let principles: [StewardshipPrinciple]
    let stats: [ImpactStat]
    let actions: [ActionLink]

    static let current = CampaignContent(
        title: "Protect parks. Travel lighter. Stay connected.",
        subtitle: "A field companion for people who want to explore responsibly, advocate clearly, and keep America’s public lands front and center.",
        mission: "Our Parks is built around a simple idea: public lands need both joy and stewardship. The app keeps that purpose close at hand with iconic places to discover, low-impact visit guidance, and clear context for protecting fragile landscapes.",
        featuredParks: [
            ParkFeature(
                name: "Arches",
                region: "Utah desert icons",
                symbol: "sun.max.fill",
                colors: [Color(red: 0.78, green: 0.41, blue: 0.24), Color(red: 0.95, green: 0.74, blue: 0.47)]
            ),
            ParkFeature(
                name: "Zion",
                region: "Canyons and cliff trails",
                symbol: "mountain.2.fill",
                colors: [Color(red: 0.36, green: 0.52, blue: 0.32), Color(red: 0.86, green: 0.77, blue: 0.47)]
            ),
            ParkFeature(
                name: "Yosemite",
                region: "Granite walls and waterfalls",
                symbol: "water.waves.and.arrow.down",
                colors: [Color(red: 0.22, green: 0.43, blue: 0.52), Color(red: 0.74, green: 0.86, blue: 0.84)]
            ),
            ParkFeature(
                name: "Mt. Rainier",
                region: "Snowfields and alpine meadows",
                symbol: "snowflake",
                colors: [Color(red: 0.29, green: 0.38, blue: 0.43), Color(red: 0.84, green: 0.89, blue: 0.88)]
            )
        ],
        directoryParks: [
            ParkDirectoryEntry(
                name: "Acadia",
                region: "Maine coast",
                category: .coastal,
                symbol: "ferry.fill",
                colors: [Color(red: 0.18, green: 0.43, blue: 0.50), Color(red: 0.65, green: 0.83, blue: 0.82)],
                summary: "Rocky shoreline, carriage roads, and sunrise crowds that reward thoughtful timing.",
                tips: ["Use shuttle options during busy months.", "Stay on marked summit routes to protect vegetation.", "Arrive early or late to spread visitation."]
            ),
            ParkDirectoryEntry(
                name: "Arches",
                region: "Utah",
                category: .desert,
                symbol: "sun.max.fill",
                colors: [Color(red: 0.78, green: 0.41, blue: 0.24), Color(red: 0.95, green: 0.74, blue: 0.47)],
                summary: "High-demand desert scenery where heat, timed entry, and trail discipline matter.",
                tips: ["Carry more water than you think you need.", "Respect crypto-biotic soil barriers.", "Check timed entry requirements before driving in."]
            ),
            ParkDirectoryEntry(
                name: "Great Smoky Mountains",
                region: "Tennessee and North Carolina",
                category: .forest,
                symbol: "tree.fill",
                colors: [Color(red: 0.24, green: 0.39, blue: 0.23), Color(red: 0.72, green: 0.79, blue: 0.54)],
                summary: "America’s most visited park, where trip planning is part of protecting the experience.",
                tips: ["Use parking tags where required.", "Choose less congested trailheads when possible.", "Keep food secured around black bears."]
            ),
            ParkDirectoryEntry(
                name: "Mt. Rainier",
                region: "Washington",
                category: .alpine,
                symbol: "snowflake",
                colors: [Color(red: 0.29, green: 0.38, blue: 0.43), Color(red: 0.84, green: 0.89, blue: 0.88)],
                summary: "Alpine meadows and glacier views with short wildflower windows that need careful protection.",
                tips: ["Stay on boardwalks in meadow zones.", "Prepare for fast weather shifts.", "Respect any habitat restoration fencing."]
            ),
            ParkDirectoryEntry(
                name: "Yosemite",
                region: "California Sierra",
                category: .alpine,
                symbol: "water.waves.and.arrow.down",
                colors: [Color(red: 0.22, green: 0.43, blue: 0.52), Color(red: 0.74, green: 0.86, blue: 0.84)],
                summary: "Iconic granite landscapes with heavy demand that makes transit, reservations, and trail etiquette especially important.",
                tips: ["Use park shuttles when available.", "Store food properly at every stop.", "Follow seasonal reservation guidance."]
            ),
            ParkDirectoryEntry(
                name: "Zion",
                region: "Southwest canyon country",
                category: .desert,
                symbol: "mountain.2.fill",
                colors: [Color(red: 0.36, green: 0.52, blue: 0.32), Color(red: 0.86, green: 0.77, blue: 0.47)],
                summary: "Steep canyon trails and shuttle-based access that work best when visitors embrace the system.",
                tips: ["Check flash flood conditions before narrow canyon hikes.", "Use the shuttle to reduce congestion.", "Give uphill hikers room on steep routes."]
            )
        ],
        principles: [
            StewardshipPrinciple(title: "Leave No Trace", detail: "Pack out what you bring in and keep fragile habitats undisturbed.", symbol: "leaf.fill"),
            StewardshipPrinciple(title: "Stick to the Path", detail: "Stay on marked trails so restoration work can actually hold.", symbol: "figure.hiking"),
            StewardshipPrinciple(title: "Reduce Waste", detail: "Choose refillables and reuse gear that keeps single-use trash out of parks.", symbol: "arrow.3.trianglepath"),
            StewardshipPrinciple(title: "Camp Responsibly", detail: "Use established sites and fire practices that protect air, soil, and wildlife.", symbol: "tent.fill"),
            StewardshipPrinciple(title: "Learn the Context", detail: "Understand seasonal closures, cultural history, and the ecosystems you are entering.", symbol: "book.closed.fill"),
            StewardshipPrinciple(title: "Lead by Example", detail: "Model the kind of visit that leaves the park better for the next group.", symbol: "person.2.fill")
        ],
        stats: [
            // NPS visitation release, March 13, 2026 (calendar year 2025).
            ImpactStat(value: "323,014,305", label: "Recreation visits in 2025"),
            ImpactStat(value: "1,386,749,187", label: "Recreation visitor hours in 2025"),
            ImpactStat(value: "13,016,577", label: "Overnight stays in 2025")
        ],
        actions: [
            ActionLink(title: "Find Your Park", subtitle: "Browse landscapes and choose a destination", symbol: "map.fill"),
            ActionLink(title: "Sustainable Visits", subtitle: "Review low-impact habits before you go", symbol: "leaf.arrow.triangle.circlepath"),
            ActionLink(title: "Land Alerts", subtitle: "Keep policy threats and closures on your radar", symbol: "exclamationmark.shield.fill")
        ]
    )
}

struct ParkFeature: Identifiable {
    let id = UUID()
    let name: String
    let region: String
    let symbol: String
    let colors: [Color]
}

struct StewardshipPrinciple: Identifiable {
    let id = UUID()
    let title: String
    let detail: String
    let symbol: String
}

struct ImpactStat: Identifiable {
    let id = UUID()
    let value: String
    let label: String
}

struct ActionLink: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let symbol: String
}

struct ParkDirectoryEntry: Identifiable {
    let id = UUID()
    let name: String
    let region: String
    let category: ParkCategory
    let symbol: String
    let colors: [Color]
    let summary: String
    let tips: [String]

    func matches(searchText: String) -> Bool {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard query.isEmpty == false else { return true }

        let searchableText = [name, region, category.rawValue, summary]
            .joined(separator: " ")
            .localizedLowercase

        return searchableText.contains(query.localizedLowercase)
    }
}

enum ParkCategory: String, CaseIterable, Identifiable {
    case alpine = "Alpine"
    case coastal = "Coastal"
    case desert = "Desert"
    case forest = "Forest"

    var id: String { rawValue }
}

enum ParkTheme {
    static let background = LinearGradient(
        colors: [
            Color(red: 0.95, green: 0.92, blue: 0.84),
            Color(red: 0.89, green: 0.84, blue: 0.72),
            Color(red: 0.77, green: 0.78, blue: 0.66)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let ink = Color(red: 0.13, green: 0.20, blue: 0.18)
    static let moss = Color(red: 0.28, green: 0.39, blue: 0.24)
    static let sand = Color(red: 0.91, green: 0.85, blue: 0.73)
    static let rust = Color(red: 0.74, green: 0.38, blue: 0.24)
}
