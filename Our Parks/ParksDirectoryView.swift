//
//  ParksDirectoryView.swift
//  Our Parks
//
//  Created by Codex on 4/6/26.
//

import SwiftUI

struct ParksDirectoryView: View {
    let showPlanner: () -> Void
    @Environment(SavedParksStore.self) private var savedParks
    @Environment(TripPlanStore.self) private var tripPlan
    @Environment(EasterEggStore.self) private var eggs
    @State private var searchText = ""
    @State private var selectedTag: ParkCategory?
    @State private var selectedSort: ParkSortOption = .featured
    @State private var highlightedPark = CampaignContent.current.directoryParks.first
    @State private var isWide = false
    @State private var rainingEmoji: String?
    private let parks = CampaignContent.current.directoryParks

    init(showPlanner: @escaping () -> Void) {
        self.showPlanner = showPlanner
    }

    private var filteredParks: [ParkDirectoryEntry] {
        let matches = parks.filter { park in
            let matchesSearch = searchText.isEmpty || park.matches(searchText: searchText)
            let matchesTag = selectedTag == nil || park.category == selectedTag
            return matchesSearch && matchesTag
        }

        switch selectedSort {
        case .featured:
            return matches
        case .name:
            return matches.sorted { $0.name.localizedCompare($1.name) == .orderedAscending }
        case .saved:
            return matches.sorted { lhs, rhs in
                let lhsSaved = savedParks.isSaved(lhs)
                let rhsSaved = savedParks.isSaved(rhs)

                if lhsSaved != rhsSaved {
                    return lhsSaved
                }

                return lhs.name.localizedCompare(rhs.name) == .orderedAscending
            }
        }
    }

    private var secretPartner: CivicPartner? {
        EasterEgg.partner(forSearch: searchText)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                CenteredContent(maxWidth: isWide ? 1100 : 760) {
                    VStack(alignment: .leading, spacing: 20) {
                        if let secretPartner {
                            CivicPartnerCard(partner: secretPartner)
                                .transition(.scale(scale: 0.92).combined(with: .opacity))
                        }

                        if let highlightedPark {
                            FeaturedDirectoryHero(park: highlightedPark)
                        }

                        ParksDirectorySummaryBar(
                            resultCount: filteredParks.count,
                            savedCount: savedParks.savedCount,
                            plannedParkName: tripPlan.selectedPark(from: parks)?.name,
                            selectedSort: $selectedSort
                        )

                        let saved = savedParks.savedParks(from: parks)
                        if saved.isEmpty == false {
                            SavedParksStrip(
                                parks: saved,
                                selectedParkID: tripPlan.selectedParkID,
                                selectPark: { park in
                                    highlightedPark = park
                                    tripPlan.setPark(park)
                                }
                            )
                        }

                        CategoryOverviewGrid(
                            parks: parks,
                            selectedCategory: selectedTag,
                            selectCategory: { selectedTag = $0 }
                        )

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Find parks by landscape, save your short list, and get lightweight visit guidance before you go.")
                                .font(.subheadline)
                                .foregroundStyle(ParkTheme.ink.opacity(0.75))

                            ScrollView(.horizontal) {
                                GlassEffectContainer(spacing: 10) {
                                    HStack(spacing: 10) {
                                        FilterChip(title: "All", isSelected: selectedTag == nil) {
                                            selectedTag = nil
                                        }

                                        ForEach(ParkCategory.allCases) { category in
                                            FilterChip(title: category.rawValue, isSelected: selectedTag == category) {
                                                selectedTag = category
                                            }
                                        }
                                    }
                                    .padding(.vertical, 4)
                                }
                            }
                            .scrollIndicators(.hidden)
                        }

                        if searchText.isEmpty == false || selectedTag != nil {
                            ActiveFilterRow(
                                searchText: searchText,
                                selectedCategory: selectedTag,
                                clearSearch: { searchText = "" },
                                clearCategory: { selectedTag = nil },
                                clearAll: {
                                    searchText = ""
                                    selectedTag = nil
                                }
                            )
                        }

                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(filteredParks) { park in
                                NavigationLink(value: park.stableID) {
                                    ParkDirectoryCard(
                                        park: park,
                                        isSaved: savedParks.isSaved(park),
                                        isSelectedForTrip: tripPlan.selectedParkID == park.stableID
                                    )
                                }
                                .buttonStyle(.plain)
                                .simultaneousGesture(TapGesture().onEnded {
                                    highlightedPark = park
                                })
                            }
                        }

                        if filteredParks.isEmpty && secretPartner == nil {
                            ContentUnavailableView("No parks found", systemImage: "binoculars", description: Text("Try a different search or switch the category filter."))
                                .frame(maxWidth: .infinity)
                                .padding(.top, 32)
                        }
                    }
                    .padding(20)
                    .animation(.smooth, value: secretPartner?.id)
                }
            }
            .onGeometryChange(for: Bool.self) { proxy in
                proxy.size.width >= 900
            } action: { newValue in
                isWide = newValue
            }
            .background(ParkTheme.background.ignoresSafeArea())
            .navigationTitle("Park Directory")
            .navigationDestination(for: String.self) { parkID in
                if let park = parks.first(where: { $0.stableID == parkID }) {
                    ParkDetailView(
                        park: park,
                        planTrip: {
                            tripPlan.setPark(park)
                            showPlanner()
                        }
                    )
                }
            }
            .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search parks or regions")
            .onChange(of: secretPartner?.id) { _, newID in
                switch newID {
                case CivicPartner.pizzaToThePolls.id:
                    eggs.discover(.pizzaSearch)
                    rainingEmoji = CivicPartner.pizzaToThePolls.emoji
                case CivicPartner.rockTheVote.id:
                    eggs.discover(.voteSearch)
                    rainingEmoji = CivicPartner.rockTheVote.emoji
                case CivicPartner.volunteerBlue.id:
                    eggs.discover(.volunteerSearch)
                    rainingEmoji = CivicPartner.volunteerBlue.emoji
                case CivicPartner.actBlue.id:
                    eggs.discover(.donateSearch)
                    rainingEmoji = CivicPartner.actBlue.emoji
                default:
                    break
                }
            }
            .sensoryFeedback(.success, trigger: secretPartner?.id) { _, newID in
                newID != nil
            }
            .sensoryFeedback(.selection, trigger: selectedTag)
            .sensoryFeedback(.selection, trigger: selectedSort)
        }
        .emojiRain($rainingEmoji)
    }

    private var columns: [GridItem] {
        isWide
            ? [GridItem(.flexible(), spacing: 16), GridItem(.flexible(), spacing: 16)]
            : [GridItem(.flexible())]
    }
}

struct ParkDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(SavedParksStore.self) private var savedParks
    @State private var isWide = false
    let park: ParkDirectoryEntry
    let planTrip: () -> Void

    init(park: ParkDirectoryEntry, planTrip: @escaping () -> Void) {
        self.park = park
        self.planTrip = planTrip
    }

    var body: some View {
        ScrollView {
            CenteredContent(maxWidth: isWide ? 1100 : 760) {
                VStack(alignment: .leading, spacing: 20) {
                    if isWide {
                        HStack(alignment: .top, spacing: 20) {
                            parkHero
                                .frame(maxWidth: .infinity)

                            sidebar
                                .frame(maxWidth: .infinity, alignment: .top)
                        }
                    } else {
                        parkHero
                        sidebar
                    }
                }
                .padding(20)
            }
        }
        .onGeometryChange(for: Bool.self) { proxy in
            proxy.size.width >= 900
        } action: { newValue in
            isWide = newValue
        }
        .background(ParkTheme.background.ignoresSafeArea())
        .navigationTitle(park.name)
        .navigationBarTitleDisplayMode(.inline)
        .sensoryFeedback(.selection, trigger: savedParks.isSaved(park))
    }

    private var sidebar: some View {
        ParkDetailSidebar(
            park: park,
            isSaved: savedParks.isSaved(park),
            savePark: { savedParks.toggle(park) },
            planTrip: {
                planTrip()
                dismiss()
            }
        )
    }

    private var parkHero: some View {
        RoundedRectangle(cornerRadius: 30, style: .continuous)
            .fill(
                LinearGradient(colors: park.colors, startPoint: .topLeading, endPoint: .bottomTrailing)
            )
            .frame(height: 280)
            .overlay {
                ParkLandscapeArt(colors: park.colors, symbol: park.symbol)
                    .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
            }
            .overlay(alignment: .topLeading) {
                VStack(alignment: .leading, spacing: 12) {
                    Image(systemName: park.symbol)
                        .font(.system(size: 34))
                        .accessibilityHidden(true)
                    Text(park.name)
                        .font(.system(.largeTitle, design: .rounded, weight: .black))
                    Text(park.region)
                        .font(.headline)
                }
                .foregroundStyle(.white)
                .padding(24)
            }
    }
}

struct ParkDetailSidebar: View {
    let park: ParkDirectoryEntry
    let isSaved: Bool
    let savePark: () -> Void
    let planTrip: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Label(park.category.rawValue, systemImage: "leaf.fill")
                .font(.headline)
                .foregroundStyle(ParkTheme.moss)

            HStack(spacing: 12) {
                Button(action: savePark) {
                    Label(isSaved ? "Saved" : "Save park", systemImage: isSaved ? "heart.fill" : "heart")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(HeroButtonStyle(fill: ParkTheme.rust, foreground: .white))

                Button(action: planTrip) {
                    Label("Plan this trip", systemImage: "calendar.badge.plus")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(HeroButtonStyle(fill: ParkTheme.moss, foreground: .white))
            }

            Text(park.summary)
                .font(.body)
                .foregroundStyle(ParkTheme.ink.opacity(0.8))

            HStack {
                ParkInfoBadge(title: park.category.rawValue, systemImage: "leaf.fill")
                ParkInfoBadge(title: park.region, systemImage: "map")
            }
            .layoutPriority(1)

            ParkPlanningSnapshot(park: park)

            Text("Visit Wisely")
                .font(.title3.weight(.bold))
                .foregroundStyle(ParkTheme.ink)

            VStack(alignment: .leading, spacing: 10) {
                ForEach(park.tips, id: \.self) { tip in
                    Label(tip, systemImage: "checkmark.circle.fill")
                        .foregroundStyle(ParkTheme.ink)
                }
            }
        }
        .padding(22)
        .background(ParkCardBackground(cornerRadius: 28))
    }
}

struct ParkDirectoryCard: View {
    let park: ParkDirectoryEntry
    let isSaved: Bool
    let isSelectedForTrip: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            ZStack(alignment: .topLeading) {
                ParkLandscapeArt(colors: park.colors, symbol: park.symbol)
                    .frame(height: 132)
                    .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))

                Image(systemName: park.symbol)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(12)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 132)

            VStack(alignment: .leading, spacing: 8) {
                Text(park.name)
                    .font(.title3.weight(.heavy))
                    .foregroundStyle(ParkTheme.ink)
                    .lineLimit(2)
                    .minimumScaleFactor(0.86)

                Text(park.region)
                    .font(.headline.weight(.semibold))
                    .foregroundStyle(ParkTheme.rust)
                    .lineLimit(2)
                    .minimumScaleFactor(0.86)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Text(park.summary)
                .font(.callout)
                .foregroundStyle(ParkTheme.ink.opacity(0.72))
                .lineLimit(3)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)

            HStack(alignment: .center) {
                Text(park.category.rawValue)
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 7)
                    .background(ParkTheme.sand.opacity(0.9), in: Capsule())
                    .foregroundStyle(ParkTheme.moss)

                if isSaved {
                    Image(systemName: "heart.fill")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(ParkTheme.rust)
                        .padding(8)
                        .background(Color.white.opacity(0.8), in: Circle())
                }

                if isSelectedForTrip {
                    Label("In planner", systemImage: "calendar.badge.checkmark")
                        .font(.caption.weight(.bold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 7)
                        .background(ParkTheme.moss.opacity(0.14), in: Capsule())
                        .foregroundStyle(ParkTheme.moss)
                }

                Spacer()

                Image(systemName: "arrow.right.circle.fill")
                    .font(.title3)
                    .foregroundStyle(ParkTheme.moss.opacity(0.8))
            }
        }
        .padding(18)
        .background(ParkCardBackground(cornerRadius: 26))
    }
}

struct ParksDirectorySummaryBar: View {
    let resultCount: Int
    let savedCount: Int
    let plannedParkName: String?
    @Binding var selectedSort: ParkSortOption

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 12) {
                DirectoryMetricTile(value: "\(resultCount)", label: "Showing", systemImage: "binoculars.fill")
                DirectoryMetricTile(value: "\(savedCount)", label: "Saved", systemImage: "heart.fill")
            }

            Menu {
                Picker("Sort parks", selection: $selectedSort) {
                    ForEach(ParkSortOption.allCases) { option in
                        Label(option.title, systemImage: option.systemImage)
                            .tag(option)
                    }
                }
            } label: {
                Label("Sort: \(selectedSort.title)", systemImage: "arrow.up.arrow.down")
                    .font(.subheadline.weight(.bold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 13)
                    .padding(.horizontal, 12)
                    .background(Color.white.opacity(0.68), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                    .foregroundStyle(ParkTheme.ink)
            }

            if let plannedParkName {
                Label("Planning for \(plannedParkName)", systemImage: "calendar.badge.checkmark")
                    .font(.subheadline.weight(.semibold))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(ParkTheme.moss.opacity(0.12), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                    .foregroundStyle(ParkTheme.moss)
            }
        }
    }
}

struct DirectoryMetricTile: View {
    let value: String
    let label: String
    let systemImage: String

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: systemImage)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(ParkTheme.rust)
                .frame(width: 32, height: 32)
                .background(Color.white.opacity(0.72), in: RoundedRectangle(cornerRadius: 12, style: .continuous))

            VStack(alignment: .leading, spacing: 1) {
                Text(value)
                    .font(.headline.weight(.heavy))
                Text(label.uppercased())
                    .font(.caption2.weight(.bold))
                    .tracking(1.1)
                    .foregroundStyle(ParkTheme.ink.opacity(0.62))
            }
            .foregroundStyle(ParkTheme.ink)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(ParkCardBackground(cornerRadius: 18))
    }
}

struct CategoryOverviewGrid: View {
    let parks: [ParkDirectoryEntry]
    let selectedCategory: ParkCategory?
    let selectCategory: (ParkCategory?) -> Void

    private let columns = [
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10)
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(eyebrow: "Browse", title: "Choose a landscape")

            LazyVGrid(columns: columns, spacing: 10) {
                Button {
                    selectCategory(nil)
                } label: {
                    CategoryOverviewTile(
                        title: "All Parks",
                        count: parks.count,
                        systemImage: "map.fill",
                        isSelected: selectedCategory == nil
                    )
                }
                .buttonStyle(.plain)

                ForEach(ParkCategory.allCases) { category in
                    Button {
                        selectCategory(category)
                    } label: {
                        CategoryOverviewTile(
                            title: category.rawValue,
                            count: parks.filter { $0.category == category }.count,
                            systemImage: category.systemImage,
                            isSelected: selectedCategory == category
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

struct CategoryOverviewTile: View {
    let title: String
    let count: Int
    let systemImage: String
    let isSelected: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: systemImage)
                .font(.headline.weight(.bold))
                .foregroundStyle(isSelected ? .white : ParkTheme.moss)
                .frame(width: 38, height: 38)
                .background(isSelected ? ParkTheme.moss : ParkTheme.sand.opacity(0.75), in: RoundedRectangle(cornerRadius: 14, style: .continuous))

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(ParkTheme.ink)
                    .lineLimit(1)
                    .minimumScaleFactor(0.82)

                Text("\(count) \(count == 1 ? "park" : "parks")")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(ParkTheme.ink.opacity(0.65))
            }

            Spacer(minLength: 0)
        }
        .padding(14)
        .background(ParkCardBackground(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(isSelected ? ParkTheme.moss.opacity(0.45) : Color.clear, lineWidth: 2)
        }
    }
}

struct ActiveFilterRow: View {
    let searchText: String
    let selectedCategory: ParkCategory?
    let clearSearch: () -> Void
    let clearCategory: () -> Void
    let clearAll: () -> Void

    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 10) {
                if searchText.isEmpty == false {
                    FilterToken(title: "\"\(searchText)\"", systemImage: "magnifyingglass", clear: clearSearch)
                }

                if let selectedCategory {
                    FilterToken(title: selectedCategory.rawValue, systemImage: selectedCategory.systemImage, clear: clearCategory)
                }

                Button("Clear all", systemImage: "xmark.circle.fill", action: clearAll)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(ParkTheme.rust)
            }
            .padding(.vertical, 2)
        }
        .scrollIndicators(.hidden)
    }
}

struct FilterToken: View {
    let title: String
    let systemImage: String
    let clear: () -> Void

    var body: some View {
        Button(action: clear) {
            Label(title, systemImage: systemImage)
                .font(.subheadline.weight(.semibold))
                .padding(.horizontal, 12)
                .padding(.vertical, 9)
                .background(Color.white.opacity(0.72), in: Capsule())
                .foregroundStyle(ParkTheme.ink)
        }
        .buttonStyle(.plain)
    }
}

struct SavedParksStrip: View {
    let parks: [ParkDirectoryEntry]
    let selectedParkID: String?
    let selectPark: (ParkDirectoryEntry) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            SectionHeader(eyebrow: "Saved", title: "Keep a few parks handy")

            ScrollView(.horizontal) {
                HStack(spacing: 10) {
                    ForEach(parks) { park in
                        Button(action: { selectPark(park) }) {
                            HStack(spacing: 8) {
                                Image(systemName: selectedParkID == park.stableID ? "calendar.badge.checkmark" : park.symbol)
                                    .font(.caption.weight(.bold))

                                Text(park.name)
                                    .font(.subheadline.weight(.semibold))
                            }
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .background(
                                selectedParkID == park.stableID ? ParkTheme.moss : Color.white.opacity(0.72),
                                in: Capsule()
                            )
                            .foregroundStyle(selectedParkID == park.stableID ? .white : ParkTheme.ink)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.vertical, 4)
            }
            .scrollIndicators(.hidden)
        }
    }
}

struct ParkPlanningSnapshot: View {
    let park: ParkDirectoryEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Planning Snapshot")
                .font(.headline)
                .foregroundStyle(ParkTheme.ink)

            VStack(spacing: 10) {
                SnapshotRow(title: "Best rhythm", value: park.category.bestRhythm, systemImage: "clock.fill")
                SnapshotRow(title: "Prep focus", value: park.category.prepFocus, systemImage: "checklist")
                SnapshotRow(title: "Stewardship cue", value: park.category.stewardshipCue, systemImage: "leaf.fill")
            }
        }
        .padding(14)
        .background(Color.white.opacity(0.5), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

struct SnapshotRow: View {
    let title: String
    let value: String
    let systemImage: String

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: systemImage)
                .font(.caption.weight(.bold))
                .foregroundStyle(ParkTheme.rust)
                .frame(width: 26, height: 26)
                .background(ParkTheme.sand.opacity(0.7), in: Circle())

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption.weight(.bold))
                    .tracking(1)
                    .foregroundStyle(ParkTheme.ink.opacity(0.58))

                Text(value)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(ParkTheme.ink)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct FeaturedDirectoryHero: View {
    let park: ParkDirectoryEntry

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .fill(LinearGradient(colors: park.colors, startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(height: 200)
                .overlay {
                    ParkLandscapeArt(colors: park.colors, symbol: park.symbol)
                        .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
                }

            Circle()
                .fill(.white.opacity(0.12))
                .frame(width: 130, height: 130)
                .offset(x: 240, y: -40)

            VStack(alignment: .leading, spacing: 8) {
                Text("Highlighted Park")
                    .font(.caption.weight(.bold))
                    .tracking(1.6)
                    .foregroundStyle(.white.opacity(0.86))
                Text(park.name)
                    .font(.system(.title, design: .rounded, weight: .black))
                    .foregroundStyle(.white)
                Text(park.summary)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.86))
                    .lineLimit(2)
            }
            .padding(20)
        }
    }
}

enum ParkSortOption: String, CaseIterable, Identifiable {
    case featured = "Featured"
    case name = "A-Z"
    case saved = "Saved first"

    var id: String { rawValue }
    var title: String { rawValue }

    var systemImage: String {
        switch self {
        case .featured:
            "sparkles"
        case .name:
            "textformat.abc"
        case .saved:
            "heart.fill"
        }
    }
}

extension ParkCategory {
    var systemImage: String {
        switch self {
        case .alpine:
            "mountain.2.fill"
        case .coastal:
            "water.waves"
        case .desert:
            "sun.max.fill"
        case .forest:
            "tree.fill"
        }
    }

    var bestRhythm: String {
        switch self {
        case .alpine:
            "Start early and keep weather windows flexible."
        case .coastal:
            "Plan around tides, wind, and shuttle timing."
        case .desert:
            "Use cool hours and avoid exposed midday routes."
        case .forest:
            "Spread visits beyond peak trailheads when possible."
        }
    }

    var prepFocus: String {
        switch self {
        case .alpine:
            "Layers, traction, sun protection, and route conditions."
        case .coastal:
            "Tide tables, rain shell, durable footwear, and parking."
        case .desert:
            "Extra water, heat limits, timed entry, and soil protection."
        case .forest:
            "Food storage, rain-ready layers, and low-crowd trail choices."
        }
    }

    var stewardshipCue: String {
        switch self {
        case .alpine:
            "Stay on hard surfaces so meadow recovery can hold."
        case .coastal:
            "Give shore habitats space and pack out every scrap."
        case .desert:
            "Protect fragile soil crusts by staying on marked paths."
        case .forest:
            "Keep food secured and let quiet areas stay quiet."
        }
    }
}

struct ParkInfoBadge: View {
    let title: String
    let systemImage: String

    var body: some View {
        Label(title, systemImage: systemImage)
            .font(.subheadline.weight(.semibold))
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.white.opacity(0.62), in: Capsule())
            .foregroundStyle(ParkTheme.ink)
    }
}

struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .foregroundStyle(isSelected ? Color.white : ParkTheme.ink)
        }
        .buttonStyle(.plain)
        .glassEffect(.regular.tint(isSelected ? ParkTheme.ink : nil).interactive(), in: .capsule)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    ParksDirectoryView(showPlanner: {})
        .environment(SavedParksStore())
        .environment(TripPlanStore())
        .environment(EasterEggStore())
}
