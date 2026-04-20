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
    let logoURL: URL
    let altNPSLogoURL: URL
    let saveUSFSURL: URL
    let saveUSFSShareImageURL: URL
    let facebookURL: URL
    let instagramURL: URL
    let socialLinks: [SocialLink]
    let featuredParks: [ParkFeature]
    let directoryParks: [ParkDirectoryEntry]
    let principles: [StewardshipPrinciple]
    let stats: [ImpactStat]
    let actions: [ActionLink]
    let forestCampaign: ForestCampaign

    static let current = CampaignContent(
        title: "Protect parks. Travel lighter. Stay connected.",
        subtitle: "A native extension of ourparks.org for people who want to explore responsibly, advocate clearly, and keep America’s public lands front and center.",
        mission: "Our Parks grew out of the AltNPS movement and the belief that national parks need both joy and stewardship. The app brings that mission into a focused mobile experience: discover iconic places, practice low-impact visitation, and take action when policy threats put parks at risk.",
        logoURL: URL(string: "https://ourparks.org/storage/glide/0e31b93aa0a63c3ebf086ba2e8b543f9.webp")!,
        altNPSLogoURL: URL(string: "https://ourparks.org/storage/images/altnps.png")!,
        saveUSFSURL: URL(string: "https://saveusfs.org/")!,
        saveUSFSShareImageURL: URL(string: "https://saveusfs.org/facebook.png")!,
        facebookURL: URL(string: "https://www.facebook.com/AltUSNationalParkService")!,
        instagramURL: URL(string: "https://www.instagram.com/altnationalparkservice/")!,
        socialLinks: [
            SocialLink(title: "Facebook", subtitle: "Follow AltUS National Park Service", symbol: "f.cursive.circle.fill", url: URL(string: "https://www.facebook.com/AltUSNationalParkService")!),
            SocialLink(title: "Instagram", subtitle: "Follow @altnationalparkservice", symbol: "camera.circle.fill", url: URL(string: "https://www.instagram.com/altnationalparkservice/")!)
        ],
        featuredParks: [
            ParkFeature(
                name: "Arches",
                region: "Utah desert icons",
                symbol: "sun.max.fill",
                colors: [Color(red: 0.78, green: 0.41, blue: 0.24), Color(red: 0.95, green: 0.74, blue: 0.47)],
                imageURL: URL(string: "https://ourparks.org/storage/glide/d8bbf49c9acf8812a8748672023cbfef.webp")!
            ),
            ParkFeature(
                name: "Zion",
                region: "Canyons and cliff trails",
                symbol: "mountain.2.fill",
                colors: [Color(red: 0.36, green: 0.52, blue: 0.32), Color(red: 0.86, green: 0.77, blue: 0.47)],
                imageURL: URL(string: "https://ourparks.org/storage/glide/04ad34515622bf2901c795c12209a6e4.webp")!
            ),
            ParkFeature(
                name: "Yosemite",
                region: "Granite walls and waterfalls",
                symbol: "water.waves.and.arrow.down",
                colors: [Color(red: 0.22, green: 0.43, blue: 0.52), Color(red: 0.74, green: 0.86, blue: 0.84)],
                imageURL: URL(string: "https://ourparks.org/storage/glide/a5f183f2e25bedadaa8ff62a1a01b4ac.webp")!
            ),
            ParkFeature(
                name: "Mt. Rainier",
                region: "Snowfields and alpine meadows",
                symbol: "snowflake",
                colors: [Color(red: 0.29, green: 0.38, blue: 0.43), Color(red: 0.84, green: 0.89, blue: 0.88)],
                imageURL: URL(string: "https://ourparks.org/storage/glide/95c84ad6d2e4c62ba8cd6b5429ec2739.webp")!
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
                tips: ["Use shuttle options during busy months.", "Stay on marked summit routes to protect vegetation.", "Arrive early or late to spread visitation."],
                websiteURL: URL(string: "https://ourparks.org/parks")!,
                imageURL: URL(string: "https://ourparks.org/storage/glide/d191cd4db53faed7dd85bc44ed69d9af.webp")!
            ),
            ParkDirectoryEntry(
                name: "Arches",
                region: "Utah",
                category: .desert,
                symbol: "sun.max.fill",
                colors: [Color(red: 0.78, green: 0.41, blue: 0.24), Color(red: 0.95, green: 0.74, blue: 0.47)],
                summary: "High-demand desert scenery where heat, timed entry, and trail discipline matter.",
                tips: ["Carry more water than you think you need.", "Respect crypto-biotic soil barriers.", "Check timed entry requirements before driving in."],
                websiteURL: URL(string: "https://ourparks.org/parks")!,
                imageURL: URL(string: "https://ourparks.org/storage/glide/d8bbf49c9acf8812a8748672023cbfef.webp")!
            ),
            ParkDirectoryEntry(
                name: "Great Smoky Mountains",
                region: "Tennessee and North Carolina",
                category: .forest,
                symbol: "tree.fill",
                colors: [Color(red: 0.24, green: 0.39, blue: 0.23), Color(red: 0.72, green: 0.79, blue: 0.54)],
                summary: "America’s most visited park, where trip planning is part of protecting the experience.",
                tips: ["Use parking tags where required.", "Choose less congested trailheads when possible.", "Keep food secured around black bears."],
                websiteURL: URL(string: "https://ourparks.org/parks")!,
                imageURL: URL(string: "https://ourparks.org/storage/glide/a5f183f2e25bedadaa8ff62a1a01b4ac.webp")!
            ),
            ParkDirectoryEntry(
                name: "Mt. Rainier",
                region: "Washington",
                category: .alpine,
                symbol: "snowflake",
                colors: [Color(red: 0.29, green: 0.38, blue: 0.43), Color(red: 0.84, green: 0.89, blue: 0.88)],
                summary: "Alpine meadows and glacier views with short wildflower windows that need careful protection.",
                tips: ["Stay on boardwalks in meadow zones.", "Prepare for fast weather shifts.", "Respect any habitat restoration fencing."],
                websiteURL: URL(string: "https://ourparks.org/parks")!,
                imageURL: URL(string: "https://ourparks.org/storage/glide/95c84ad6d2e4c62ba8cd6b5429ec2739.webp")!
            ),
            ParkDirectoryEntry(
                name: "Yosemite",
                region: "California Sierra",
                category: .alpine,
                symbol: "water.waves.and.arrow.down",
                colors: [Color(red: 0.22, green: 0.43, blue: 0.52), Color(red: 0.74, green: 0.86, blue: 0.84)],
                summary: "Iconic granite landscapes with heavy demand that makes transit, reservations, and trail etiquette especially important.",
                tips: ["Use park shuttles when available.", "Store food properly at every stop.", "Follow seasonal reservation guidance."],
                websiteURL: URL(string: "https://ourparks.org/parks")!,
                imageURL: URL(string: "https://ourparks.org/storage/glide/a5f183f2e25bedadaa8ff62a1a01b4ac.webp")!
            ),
            ParkDirectoryEntry(
                name: "Zion",
                region: "Southwest canyon country",
                category: .desert,
                symbol: "mountain.2.fill",
                colors: [Color(red: 0.36, green: 0.52, blue: 0.32), Color(red: 0.86, green: 0.77, blue: 0.47)],
                summary: "Steep canyon trails and shuttle-based access that work best when visitors embrace the system.",
                tips: ["Check flash flood conditions before narrow canyon hikes.", "Use the shuttle to reduce congestion.", "Give uphill hikers room on steep routes."],
                websiteURL: URL(string: "https://ourparks.org/parks")!,
                imageURL: URL(string: "https://ourparks.org/storage/glide/04ad34515622bf2901c795c12209a6e4.webp")!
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
            ImpactStat(value: "311,985,998", label: "Recreation visits in 2022"),
            ImpactStat(value: "1,358,946,990", label: "Recreation visitor hours in 2022"),
            ImpactStat(value: "15,703,311,966", label: "Recreation visits since 1904")
        ],
        actions: [
            ActionLink(title: "Park Pledge", subtitle: "Add your name to the mission", symbol: "checkmark.seal.fill", url: URL(string: "https://ourparks.org/")!),
            ActionLink(title: "Find Your Park", subtitle: "Jump into the parks directory", symbol: "map.fill", url: URL(string: "https://ourparks.org/parks")!),
            ActionLink(title: "Sustainable Visits", subtitle: "Read the low-impact guidance", symbol: "leaf.arrow.triangle.circlepath", url: URL(string: "https://ourparks.org/")!),
            ActionLink(title: "Policy Attacks", subtitle: "Track current threats to public lands", symbol: "exclamationmark.shield.fill", url: URL(string: "https://ourparks.org/attacks")!),
            ActionLink(title: "Save USFS", subtitle: "Follow the forest campaign and pressure brands", symbol: "pine.tree.fill", url: URL(string: "https://saveusfs.org/")!)
        ],
        forestCampaign: ForestCampaign(
            eyebrow: "Forest Defense",
            title: "Save the U.S. Forest Service",
            subtitle: "The AltNPS network is also using SaveUSFS.org to track attacks on 193 million acres of public forest land and push the outdoor industry to speak up.",
            urgencyLine: "The campaign frames this as an unprecedented dismantling of U.S. Forest Service capacity, with office closures, research losses, and political restructuring that could reshape how public forests are managed.",
            heroImageURL: URL(string: "https://saveusfs.org/facebook.png")!,
            metrics: [
                CampaignMetric(value: "193M", label: "acres at stake"),
                CampaignMetric(value: "16%", label: "workforce lost"),
                CampaignMetric(value: "57", label: "research stations targeted")
            ],
            developments: [
                CampaignDevelopment(title: "Mass staffing losses", detail: "The campaign says deep staffing cuts and forced exits are already hollowing out on-the-ground stewardship capacity."),
                CampaignDevelopment(title: "Research and regional structure under pressure", detail: "It highlights closed regional offices and threatened research infrastructure as a direct hit to science-based management."),
                CampaignDevelopment(title: "Brand accountability push", detail: "SaveUSFS.org gives supporters language and context for pressing major outdoor brands to publicly defend public forests.")
            ],
            actionLinks: [
                ActionLink(title: "Open SaveUSFS.org", subtitle: "Read the full forest campaign", symbol: "safari.fill", url: URL(string: "https://saveusfs.org/")!),
                ActionLink(title: "Use the action toolkit", subtitle: "Get campaign context before posting or contacting brands", symbol: "text.bubble.fill", url: URL(string: "https://saveusfs.org/")!)
            ]
        )
    )
}

struct ParkFeature: Identifiable {
    let id = UUID()
    let name: String
    let region: String
    let symbol: String
    let colors: [Color]
    let imageURL: URL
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
    let url: URL
}

struct SocialLink: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let symbol: String
    let url: URL
}

struct ForestCampaign {
    let eyebrow: String
    let title: String
    let subtitle: String
    let urgencyLine: String
    let heroImageURL: URL
    let metrics: [CampaignMetric]
    let developments: [CampaignDevelopment]
    let actionLinks: [ActionLink]
}

struct CampaignMetric: Identifiable {
    let id = UUID()
    let value: String
    let label: String
}

struct CampaignDevelopment: Identifiable {
    let id = UUID()
    let title: String
    let detail: String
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
    let websiteURL: URL
    let imageURL: URL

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
