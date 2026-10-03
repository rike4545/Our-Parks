//
//  EasterEggs.swift
//  Our Parks
//
//  Hidden civic-engagement nods to Pizza to the Polls and Rock the Vote.
//  Public lands are protected by people who show up — at trailheads and at the polls.
//

import Foundation
import SwiftUI

// MARK: - Partners

struct CivicPartner: Identifiable {
    let id: String
    let name: String
    let tagline: String
    let detail: String
    let emoji: String
    let symbol: String
    let colors: [Color]
    let primaryAction: CivicLink
    let secondaryActions: [CivicLink]

    static let pizzaToThePolls = CivicPartner(
        id: "polls.pizza",
        name: "Pizza to the Polls",
        tagline: "Help feed democracy.",
        detail: "A nonpartisan nonprofit that delivers free food to people waiting in long lines at polling places and civic events. Spot a long line on Election Day? Let them know and the pizza comes to you.",
        emoji: "🍕",
        symbol: "fork.knife.circle.fill",
        colors: [Color(red: 0.86, green: 0.27, blue: 0.18), Color(red: 0.98, green: 0.72, blue: 0.29)],
        primaryAction: CivicLink(
            title: "Visit polls.pizza",
            subtitle: "Report a long line or chip in for a delivery",
            symbol: "takeoutbag.and.cup.and.straw.fill",
            url: URL(string: "https://polls.pizza/")!
        ),
        secondaryActions: []
    )

    static let rockTheVote = CivicPartner(
        id: "rockthevote.org",
        name: "Rock the Vote",
        tagline: "Build the political power of young people.",
        detail: "A nonpartisan nonprofit that has spent more than 30 years using pop culture and technology to get people registered and to the polls. Parks policy is made by the people we elect.",
        emoji: "🗳️",
        symbol: "checkmark.seal.fill",
        colors: [Color(red: 0.11, green: 0.16, blue: 0.36), Color(red: 0.83, green: 0.16, blue: 0.24)],
        primaryAction: CivicLink(
            title: "Register to vote",
            subtitle: "It takes about two minutes",
            symbol: "pencil.and.list.clipboard",
            url: URL(string: "https://www.rockthevote.org/how-to-vote/register-to-vote/")!
        ),
        secondaryActions: [
            CivicLink(
                title: "Am I registered?",
                subtitle: "Check your registration status",
                symbol: "person.crop.circle.badge.checkmark",
                url: URL(string: "https://www.rockthevote.org/how-to-vote/am-i-registered-to-vote/")!
            ),
            CivicLink(
                title: "Get election reminders",
                subtitle: "Never miss a deadline",
                symbol: "bell.badge.fill",
                url: URL(string: "https://www.rockthevote.org/how-to-vote/get-election-reminders/")!
            )
        ]
    )

    static let volunteerBlue = CivicPartner(
        id: "mobilize.us/volunteerblue",
        name: "Volunteer Blue",
        tagline: "Find a way to show up near you.",
        detail: "Volunteer Blue and Together We Elect list volunteer shifts, events, and petitions on Mobilize. Canvass, phone bank, write postcards, or join an event, from home or nearby.",
        emoji: "💙",
        symbol: "hand.raised.fill",
        colors: [Color(red: 0.07, green: 0.25, blue: 0.62), Color(red: 0.27, green: 0.58, blue: 0.93)],
        primaryAction: CivicLink(
            title: "Find a volunteer shift",
            subtitle: "Events and petitions near you on Mobilize",
            symbol: "mappin.and.ellipse",
            url: URL(string: "https://www.mobilize.us/volunteerblue/")!
        ),
        secondaryActions: []
    )

    static let actBlue = CivicPartner(
        id: "actblue.com/directory",
        name: "ActBlue Directory",
        tagline: "Chip in where it counts.",
        detail: "Browse candidates, ballot initiatives, and party committees in every state, and filter by office or location to find campaigns to support.",
        emoji: "💸",
        symbol: "dollarsign.circle.fill",
        colors: [Color(red: 0.0, green: 0.30, blue: 0.62), Color(red: 0.16, green: 0.47, blue: 0.80)],
        primaryAction: CivicLink(
            title: "Browse the directory",
            subtitle: "Candidates, ballot measures, and committees",
            symbol: "magnifyingglass.circle.fill",
            url: URL(string: "https://secure.actblue.com/directory")!
        ),
        secondaryActions: []
    )
}

struct CivicLink: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let symbol: String
    let url: URL
}

// MARK: - Egg registry

enum EasterEgg: String, CaseIterable, Identifiable {
    case pizzaSearch
    case voteSearch
    case volunteerSearch
    case donateSearch
    case logoHold
    case legacySite
    case electionDay
    case checklistBonus

    var id: String { rawValue }

    var hint: String {
        switch self {
        case .pizzaSearch: "Search the directory for your favorite food."
        case .voteSearch: "Search the directory for what democracy runs on."
        case .volunteerSearch: "Search the directory for a way to give your time."
        case .donateSearch: "Search the directory for a way to chip in."
        case .logoHold: "Press and hold the Our Parks logo."
        case .legacySite: "Tap the Our Parks logo five times to visit the original campaign."
        case .electionDay: "Plan a trip for the first Tuesday after the first Monday in November."
        case .checklistBonus: "Finish every item on the stewardship checklist."
        }
    }

    /// Which partner a search query unlocks, if any.
    static func partner(forSearch query: String) -> CivicPartner? {
        let normalized = query.trimmingCharacters(in: .whitespacesAndNewlines).localizedLowercase
        guard normalized.isEmpty == false else { return nil }

        if ["pizza", "🍕", "slice", "pepperoni"].contains(where: { normalized.contains($0) }) {
            return .pizzaToThePolls
        }
        if ["volunteer", "canvass", "phone bank", "phonebank", "postcard", "mobilize", "💙"].contains(where: { normalized.contains($0) }) {
            return .volunteerBlue
        }
        if ["donate", "donation", "chip in", "actblue", "fundraise", "contribute", "💸"].contains(where: { normalized.contains($0) }) {
            return .actBlue
        }
        if ["vote", "voting", "ballot", "rock the", "register", "🗳"].contains(where: { normalized.contains($0) }) {
            return .rockTheVote
        }
        return nil
    }
}

@Observable
final class EasterEggStore {
    private static let storageKey = "easter_eggs_found"
    @ObservationIgnored private let userDefaults: UserDefaults
    private(set) var found: Set<String>

    var foundCount: Int { found.count }
    var totalCount: Int { EasterEgg.allCases.count }

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
        self.found = Set(userDefaults.stringArray(forKey: Self.storageKey) ?? [])
    }

    func hasFound(_ egg: EasterEgg) -> Bool {
        found.contains(egg.rawValue)
    }

    /// Records a discovery. Returns `true` the first time an egg is found.
    @discardableResult
    func discover(_ egg: EasterEgg) -> Bool {
        guard found.insert(egg.rawValue).inserted else { return false }
        userDefaults.set(found.sorted(), forKey: Self.storageKey)
        return true
    }
}

// MARK: - Election Day

enum ElectionDay {
    /// U.S. federal Election Day: the Tuesday after the first Monday in November,
    /// which always lands between November 2 and November 8.
    static func isElectionDay(_ date: Date, calendar: Calendar = .current) -> Bool {
        let parts = calendar.dateComponents([.month, .day, .weekday], from: date)
        guard parts.month == 11, let day = parts.day, let weekday = parts.weekday else { return false }
        return weekday == 3 && (2...8).contains(day)
    }

    /// The next Election Day on or after `date`.
    static func next(onOrAfter date: Date, calendar: Calendar = .current) -> Date? {
        let start = calendar.startOfDay(for: date)
        let year = calendar.component(.year, from: start)

        for candidateYear in year...(year + 1) {
            for day in 2...8 {
                guard let candidate = calendar.date(from: DateComponents(year: candidateYear, month: 11, day: day)) else { continue }
                if isElectionDay(candidate, calendar: calendar), candidate >= start {
                    return candidate
                }
            }
        }
        return nil
    }
}

// MARK: - Views

struct CivicPartnerCard: View {
    let partner: CivicPartner
    var headline: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(headline?.uppercased() ?? "SECRET TRAIL FOUND")
                        .font(.caption.weight(.heavy))
                        .tracking(1.6)
                        .foregroundStyle(.white.opacity(0.85))

                    Text(partner.name)
                        .font(.system(.title2, design: .rounded, weight: .black))
                        .foregroundStyle(.white)

                    Text(partner.tagline)
                        .font(.headline)
                        .foregroundStyle(.white.opacity(0.9))
                }

                Spacer()

                Text(partner.emoji)
                    .font(.system(size: 44))
                    .accessibilityHidden(true)
            }

            Text(partner.detail)
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.88))
                .fixedSize(horizontal: false, vertical: true)

            GlassEffectContainer(spacing: 10) {
                VStack(spacing: 10) {
                    ForEach([partner.primaryAction] + partner.secondaryActions) { action in
                        Link(destination: action.url) {
                            HStack(spacing: 12) {
                                Image(systemName: action.symbol)
                                    .font(.headline)
                                    .frame(width: 28)

                                VStack(alignment: .leading, spacing: 2) {
                                    Text(action.title)
                                        .font(.headline)
                                    Text(action.subtitle)
                                        .font(.caption)
                                        .opacity(0.8)
                                }

                                Spacer()

                                Image(systemName: "arrow.up.right")
                            }
                            .foregroundStyle(.white)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .contentShape(.rect(cornerRadius: 18))
                        }
                        .glassEffect(.regular.tint(.white.opacity(0.08)).interactive(), in: .rect(cornerRadius: 18))
                    }
                }
            }
        }
        .padding(20)
        .background(
            LinearGradient(colors: partner.colors, startPoint: .topLeading, endPoint: .bottomTrailing),
            in: RoundedRectangle(cornerRadius: 28, style: .continuous)
        )
        .shadow(color: partner.colors.first?.opacity(0.3) ?? .clear, radius: 18, y: 10)
        .accessibilityElement(children: .contain)
    }
}

/// A short celebratory shower of emoji. Skipped entirely when Reduce Motion is on.
struct EmojiRainOverlay: View {
    let emoji: String
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var drops: [EmojiDrop] = (0..<28).map { _ in EmojiDrop() }
    @State private var hasFallen = false

    init(emoji: String) {
        self.emoji = emoji
    }

    var body: some View {
        if reduceMotion == false {
            GeometryReader { proxy in
                ForEach(drops) { drop in
                    Text(emoji)
                        .font(.system(size: drop.size))
                        .rotationEffect(.degrees(hasFallen ? drop.spin : 0))
                        .position(
                            x: drop.x * proxy.size.width,
                            y: hasFallen ? proxy.size.height + 80 : -80
                        )
                        .animation(.easeIn(duration: drop.duration).delay(drop.delay), value: hasFallen)
                }
            }
            .ignoresSafeArea()
            .allowsHitTesting(false)
            .accessibilityHidden(true)
            .onAppear { hasFallen = true }
        }
    }
}

struct EmojiDrop: Identifiable {
    let id = UUID()
    let x = Double.random(in: 0.05...0.95)
    let size = CGFloat.random(in: 22...44)
    let spin = Double.random(in: -540...540)
    let duration = Double.random(in: 1.6...2.6)
    let delay = Double.random(in: 0...0.6)
}

extension View {
    /// Plays an emoji shower whenever `emoji` becomes non-nil, then clears it.
    func emojiRain(_ emoji: Binding<String?>) -> some View {
        overlay {
            if let value = emoji.wrappedValue {
                EmojiRainOverlay(emoji: value)
                    .id(value)
                    .task(id: value) {
                        try? await Task.sleep(for: .seconds(3.4))
                        emoji.wrappedValue = nil
                    }
            }
        }
    }
}

struct SecretTrailsSheet: View {
    @Environment(EasterEggStore.self) private var eggs
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Protecting parks doesn’t stop at the trailhead. The people we elect decide park budgets, staffing, and which lands stay public.")
                        .font(.body)
                        .foregroundStyle(ParkTheme.ink.opacity(0.8))

                    if let electionDay = ElectionDay.next(onOrAfter: .now) {
                        Label {
                            Text("Next Election Day: \(electionDay.formatted(.dateTime.weekday(.wide).month(.wide).day().year()))")
                        } icon: {
                            Image(systemName: "calendar.badge.exclamationmark")
                        }
                        .font(.headline)
                        .foregroundStyle(ParkTheme.ink)
                    }

                    CivicPartnerCard(partner: .rockTheVote, headline: "Step one")
                    CivicPartnerCard(partner: .pizzaToThePolls, headline: "Step two")
                    CivicPartnerCard(partner: .volunteerBlue, headline: "Step three")
                    CivicPartnerCard(partner: .actBlue, headline: "Step four")

                    VStack(alignment: .leading, spacing: 12) {
                        SectionHeader(
                            eyebrow: "Secret Trails",
                            title: "\(eggs.foundCount) of \(eggs.totalCount) found"
                        )

                        ForEach(EasterEgg.allCases) { egg in
                            let isFound = eggs.hasFound(egg)
                            Label {
                                Text(isFound ? egg.hint : "???")
                                    .foregroundStyle(ParkTheme.ink.opacity(isFound ? 0.85 : 0.45))
                            } icon: {
                                Image(systemName: isFound ? "checkmark.seal.fill" : "lock.fill")
                                    .foregroundStyle(isFound ? ParkTheme.moss : ParkTheme.ink.opacity(0.35))
                            }
                            .font(.subheadline)
                            .accessibilityLabel(isFound ? "Found: \(egg.hint)" : "Not found yet")
                        }
                    }
                    .padding(18)
                    .background(ParkCardBackground())
                }
                .padding(20)
            }
            .background(ParkTheme.background.ignoresSafeArea())
            .navigationTitle("Parks Need Voters")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done", systemImage: "checkmark") { dismiss() }
                }
            }
        }
        .presentationDetents([.medium, .large])
        .presentationBackground(.thinMaterial)
    }
}
