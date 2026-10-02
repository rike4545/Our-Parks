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
    @State private var highlightedPark = CampaignContent.current.directoryParks.first
    @State private var isWide = false
    @State private var rainingEmoji: String?
    private let parks = CampaignContent.current.directoryParks

    init(showPlanner: @escaping () -> Void) {
        self.showPlanner = showPlanner
    }

    private var filteredParks: [ParkDirectoryEntry] {
        parks.filter { park in
            let matchesSearch = searchText.isEmpty || park.matches(searchText: searchText)
            let matchesTag = selectedTag == nil || park.category == selectedTag
            return matchesSearch && matchesTag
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

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Find parks that match the spirit of the website and get lightweight visit guidance before you go.")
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
                            ContentUnavailableView.search(text: searchText)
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
                default:
                    break
                }
            }
            .sensoryFeedback(.success, trigger: secretPartner?.id) { _, newID in
                newID != nil
            }
            .sensoryFeedback(.selection, trigger: selectedTag)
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

                    Link(destination: park.websiteURL) {
                        Label("Open on Our Parks", systemImage: "arrow.up.right.square.fill")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(HeroButtonStyle(fill: ParkTheme.ink, foreground: .white))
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
        .toolbar {
            ToolbarItem(placement: .topBarPinnedTrailing) {
                ShareLink(item: park.websiteURL, subject: Text(park.name), message: Text(park.summary)) {
                    Label("Share \(park.name)", systemImage: "square.and.arrow.up")
                }
            }
        }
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
                RemoteParkImage(url: park.imageURL, colors: park.colors)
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
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top, spacing: 14) {
                ZStack(alignment: .topLeading) {
                    RoundedRectangle(cornerRadius: 22, style: .continuous)
                        .fill(LinearGradient(colors: park.colors, startPoint: .topLeading, endPoint: .bottomTrailing))

                    RemoteParkImage(url: park.imageURL, colors: park.colors)
                        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))

                    Image(systemName: park.symbol)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(10)
                }
                .frame(width: 120, height: 92)

                VStack(alignment: .leading, spacing: 6) {
                    Text(park.name)
                        .font(.title3.weight(.bold))
                        .foregroundStyle(ParkTheme.ink)
                        .lineLimit(2)
                        .fixedSize(horizontal: false, vertical: true)

                    Text(park.region)
                        .font(.headline.weight(.medium))
                        .foregroundStyle(ParkTheme.rust)
                        .lineLimit(2)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .layoutPriority(1)
            }

            Text(park.summary)
                .font(.body)
                .foregroundStyle(ParkTheme.ink.opacity(0.72))
                .lineLimit(3)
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
                    Text("In planner")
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

struct FeaturedDirectoryHero: View {
    let park: ParkDirectoryEntry

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .fill(LinearGradient(colors: park.colors, startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(height: 200)
                .overlay {
                    RemoteParkImage(url: park.imageURL, colors: park.colors)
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
