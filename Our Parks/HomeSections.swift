//
//  HomeSections.swift
//  Our Parks
//
//  Created by Codex on 4/6/26.
//

import SwiftUI

struct HeroSection: View {
    let campaign: CampaignContent
    var onBrandTap: () -> Void = {}
    var onBrandLongPress: () -> Void = {}

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack {
                BrandMark()
                .frame(width: 58, height: 58)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .contentShape(.rect(cornerRadius: 16))
                .onTapGesture(perform: onBrandTap)
                .onLongPressGesture(minimumDuration: 0.8, perform: onBrandLongPress)
                .accessibilityAddTraits(.isButton)

                Text("OUR PARKS")
                    .font(.caption.weight(.bold))
                    .tracking(2)
                    .foregroundStyle(ParkTheme.moss)

                Spacer()

                Label("Field companion", systemImage: "binoculars")
                    .font(.caption.weight(.semibold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 7)
                    .foregroundStyle(ParkTheme.ink)
                    .glassEffect(.regular, in: .capsule)
            }

            Text(campaign.title)
                .font(.system(.largeTitle, design: .rounded, weight: .black))
                .foregroundStyle(ParkTheme.ink)
                .fixedSize(horizontal: false, vertical: true)

            Text(campaign.subtitle)
                .font(.headline)
                .foregroundStyle(ParkTheme.ink.opacity(0.8))

            Text(campaign.mission)
                .font(.body)
                .foregroundStyle(ParkTheme.ink.opacity(0.72))

            GlassEffectContainer(spacing: 10) {
                HStack(spacing: 10) {
                    MetricPill(value: "6", label: "practices")
                    // National Park Service, 2025 recreation visits (323,014,305), released March 13, 2026.
                    MetricPill(value: "323M", label: "park visits in 2025")
                }
            }

            HStack(spacing: 12) {
                ForEach(Array(campaign.actions.prefix(2))) { action in
                    HStack {
                        Label(action.title, systemImage: action.symbol)
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                    }
                    .padding(.vertical, 14)
                    .padding(.horizontal, 16)
                    .background(action.title == "Find Your Park" ? ParkTheme.ink : ParkTheme.sand, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                    .foregroundStyle(action.title == "Find Your Park" ? .white : ParkTheme.ink)
                }
            }
        }
        .padding(24)
        .background(
            ZStack(alignment: .topTrailing) {
                RoundedRectangle(cornerRadius: 32, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color.white.opacity(0.9), ParkTheme.sand.opacity(0.95), Color(red: 0.84, green: 0.87, blue: 0.77)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                Circle()
                    .fill(ParkTheme.rust.opacity(0.18))
                    .frame(width: 180, height: 180)
                    .offset(x: 60, y: -50)

                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(Color.white.opacity(0.12))
                    .frame(width: 140, height: 140)
                    .offset(x: 30, y: 70)

                Image(systemName: "mountain.2.fill")
                    .font(.system(size: 92))
                    .foregroundStyle(ParkTheme.moss.opacity(0.18))
                    .padding(24)
            }
            .accessibilityHidden(true)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 32, style: .continuous)
                .stroke(Color.white.opacity(0.55), lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.08), radius: 24, y: 10)
    }
}

struct QuickActionsSection: View {
    let actions: [ActionLink]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeader(eyebrow: "Prepare", title: "Keep the essentials close before each visit")

            ForEach(actions) { action in
                HStack(spacing: 14) {
                    Image(systemName: action.symbol)
                        .font(.title3)
                        .foregroundStyle(ParkTheme.rust)
                        .frame(width: 42, height: 42)
                        .background(Color.white.opacity(0.8), in: RoundedRectangle(cornerRadius: 14, style: .continuous))

                    VStack(alignment: .leading, spacing: 4) {
                        Text(action.title)
                            .font(.headline)
                            .foregroundStyle(ParkTheme.ink)

                        Text(action.subtitle)
                            .font(.subheadline)
                            .foregroundStyle(ParkTheme.ink.opacity(0.7))
                    }

                    Spacer()

                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(ParkTheme.moss)
                }
                .padding(16)
                .background(ParkCardBackground())
            }
        }
    }
}

struct FeaturedParksSection: View {
    let parks: [ParkFeature]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeader(eyebrow: "Explore", title: "Featured landscapes to start with")

            ScrollView(.horizontal) {
                LazyHStack(spacing: 14) {
                    ForEach(parks) { park in
                        VStack(alignment: .leading, spacing: 18) {
                            Spacer()

                            Text(park.name)
                                .font(.title3.weight(.bold))
                                .foregroundStyle(.white)
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)

                            Text(park.region)
                                .font(.footnote.weight(.medium))
                                .foregroundStyle(.white.opacity(0.82))
                                .lineLimit(2)
                        }
                        .padding(18)
                        .frame(width: 156, height: 204)
                        .background(
                            ParkLandscapeArt(colors: park.colors, symbol: park.symbol)
                                .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
                        )
                        .overlay(alignment: .topLeading) {
                            Image(systemName: park.symbol)
                                .font(.system(size: 30))
                                .foregroundStyle(.white.opacity(0.95))
                                .padding(18)
                        }
                        .overlay(alignment: .bottomTrailing) {
                            Circle()
                                .fill(.white.opacity(0.12))
                                .frame(width: 80, height: 80)
                                .padding(14)
                        }
                        .shadow(color: Color.black.opacity(0.12), radius: 18, y: 10)
                        .accessibilityElement(children: .combine)
                    }
                }
                .scrollTargetLayout()
                .padding(.vertical, 4)
                .padding(.leading, 2)
                .padding(.trailing, 20)
            }
            .scrollIndicators(.hidden)
            .scrollTargetBehavior(.viewAligned)
        }
    }
}

struct StewardshipSection: View {
    let principles: [StewardshipPrinciple]

    private let columns = [
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14)
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeader(eyebrow: "Visit Wisely", title: "Responsible practices for better trips")

            LazyVGrid(columns: columns, spacing: 14) {
                ForEach(principles) { principle in
                    VStack(alignment: .leading, spacing: 12) {
                        Image(systemName: principle.symbol)
                            .font(.title3)
                            .foregroundStyle(ParkTheme.moss)
                            .frame(width: 42, height: 42)
                            .background(ParkTheme.sand.opacity(0.75), in: RoundedRectangle(cornerRadius: 14, style: .continuous))

                        Text(principle.title)
                            .font(.headline)
                            .foregroundStyle(ParkTheme.ink)

                        Text(principle.detail)
                            .font(.footnote)
                            .foregroundStyle(ParkTheme.ink.opacity(0.72))
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(ParkCardBackground())
                }
            }
        }
    }
}

struct ImpactSection: View {
    let stats: [ImpactStat]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeader(eyebrow: "Impact", title: "The scale behind the stewardship ask")

            VStack(spacing: 12) {
                ForEach(stats) { stat in
                    HStack(alignment: .firstTextBaseline) {
                        Text(stat.value)
                            .font(.system(.title2, design: .rounded, weight: .heavy))
                            .foregroundStyle(ParkTheme.ink)
                            .minimumScaleFactor(0.7)

                        Spacer(minLength: 16)

                        Text(stat.label)
                            .font(.subheadline.weight(.medium))
                            .multilineTextAlignment(.trailing)
                            .foregroundStyle(ParkTheme.ink.opacity(0.72))
                    }
                    .padding(18)
                    .background(
                        ParkCardBackground(cornerRadius: 22)
                    )
                }
            }
        }
    }
}

struct StorySection: View {
    let campaign: CampaignContent

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            VStack(alignment: .leading, spacing: 4) {
                Text("WHY THIS APP")
                    .font(.caption.weight(.bold))
                    .tracking(1.6)
                    .foregroundStyle(ParkTheme.sand)

                Text("A mobile companion, not a separate brand")
                    .font(.title3.weight(.bold))
                    .foregroundStyle(.white)
            }

            Text("This app keeps the useful pieces close at hand: featured parks, responsible visitation guidance, trip prep, and simple reminders that help each visit leave less impact behind.")
                .font(.body)
                .foregroundStyle(.white.opacity(0.82))

            Text("The goal is straightforward: make the next visit easier to plan and gentler on the places people came to see.")
                .font(.body.weight(.medium))
                .foregroundStyle(.white)

            BrandStoryMark()
            .frame(height: 120)
            .padding(.top, 6)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(ParkTheme.ink)
        )
        .overlay(alignment: .topTrailing) {
            Image(systemName: "tree.fill")
                .font(.system(size: 58))
                .foregroundStyle(.white.opacity(0.12))
                .padding(20)
        }
        .foregroundStyle(.white)
    }
}

struct MetricPill: View {
    let value: String
    let label: String

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value)
                .font(.headline.weight(.heavy))
            Text(label)
                .font(.caption.weight(.semibold))
                .foregroundStyle(ParkTheme.ink.opacity(0.62))
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .glassEffect(.regular.tint(.white.opacity(0.35)), in: .rect(cornerRadius: 16))
        .accessibilityElement(children: .combine)
    }
}

struct SectionHeader: View {
    let eyebrow: String
    let title: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(eyebrow.uppercased())
                .font(.caption.weight(.bold))
                .tracking(1.6)
                .foregroundStyle(ParkTheme.rust)

            Text(title)
                .font(.title3.weight(.bold))
                .foregroundStyle(ParkTheme.ink)
        }
        .padding(.bottom, 2)
    }
}

struct BrandMark: View {
    var body: some View {
        Image("BrandMark")
            .resizable()
            .scaledToFit()
            .accessibilityLabel("Our Parks")
    }
}

struct BrandStoryMark: View {
    var body: some View {
        HStack(spacing: 16) {
            BrandMark()
                .frame(width: 84, height: 84)
                .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 6) {
                Text("OUR PARKS")
                    .font(.headline.weight(.heavy))
                    .tracking(2)
                    .foregroundStyle(.white)

                Text("Public lands, responsible visits, and trip prep in one field companion.")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.white.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
        .padding(16)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .accessibilityElement(children: .combine)
    }
}

struct ParkCardBackground: View {
    var cornerRadius: CGFloat = 24

    var body: some View {
        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
            .fill(Color.white.opacity(0.62))
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(Color.white.opacity(0.45), lineWidth: 1)
            }
            .shadow(color: Color.black.opacity(0.05), radius: 16, y: 8)
    }
}

struct ParkLandscapeArt: View {
    let colors: [Color]
    let symbol: String

    var body: some View {
        GeometryReader { proxy in
            let shortSide = min(proxy.size.width, proxy.size.height)

            ZStack {
                LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)

                Circle()
                    .fill(Color.white.opacity(0.2))
                    .frame(width: shortSide * 1.15, height: shortSide * 1.15)
                    .offset(x: proxy.size.width * 0.22, y: -proxy.size.height * 0.28)

                Image(systemName: "mountain.2.fill")
                    .font(.system(size: shortSide * 0.58, weight: .bold))
                    .foregroundStyle(Color.white.opacity(0.28))
                    .offset(x: -proxy.size.width * 0.18, y: proxy.size.height * 0.12)

                Image(systemName: symbol)
                    .font(.system(size: shortSide * 0.3, weight: .semibold))
                    .foregroundStyle(Color.white.opacity(0.92))
                    .offset(x: proxy.size.width * 0.22, y: proxy.size.height * 0.22)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
            .overlay {
                LinearGradient(
                    colors: [Color.black.opacity(0.1), Color.black.opacity(0.4)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            }
        }
        .clipped()
        .accessibilityHidden(true)
    }
}

struct HeroButtonStyle: ButtonStyle {
    let fill: Color
    let foreground: Color
    @Environment(\.isEnabled) private var isEnabled

    init(fill: Color, foreground: Color) {
        self.fill = fill
        self.foreground = foreground
    }

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.vertical, 14)
            .padding(.horizontal, 16)
            .background(fill.opacity(configuration.isPressed ? 0.82 : 1), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            .foregroundStyle(foreground)
            .opacity(isEnabled ? 1 : 0.5)
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.snappy(duration: 0.2), value: configuration.isPressed)
            .contentShape(.rect(cornerRadius: 18))
    }
}
