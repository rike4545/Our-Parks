//
//  HomeSections.swift
//  Our Parks
//
//  Created by Codex on 4/6/26.
//

import SwiftUI

struct HeroSection: View {
    let campaign: CampaignContent
    var onLogoTapped: () -> Void = {}

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack {
                AsyncImage(url: campaign.logoURL) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                        .tint(ParkTheme.moss)
                }
                .frame(width: 58, height: 58)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .contentShape(.rect(cornerRadius: 16))
                .onTapGesture(perform: onLogoTapped)
                .accessibilityLabel("Our Parks logo")

                Text("OUR PARKS")
                    .font(.caption.weight(.bold))
                    .tracking(2)
                    .foregroundStyle(ParkTheme.moss)

                Spacer()

                Label("Native companion", systemImage: "sparkles")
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
                    MetricPill(value: "3", label: "tabs")
                    MetricPill(value: "311M+", label: "visits")
                }
            }

            HStack(spacing: 12) {
                Link(destination: campaign.actions[0].url) {
                    Label("Take the Pledge", systemImage: "heart.fill")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(HeroButtonStyle(fill: ParkTheme.ink, foreground: .white))

                Link(destination: campaign.actions[1].url) {
                    Label("Find a Park", systemImage: "binoculars.fill")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(HeroButtonStyle(fill: ParkTheme.sand, foreground: ParkTheme.ink))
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
            SectionHeader(eyebrow: "Act", title: "Bring the website’s action paths into the app")

            ForEach(actions) { action in
                Link(destination: action.url) {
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

                        Image(systemName: "arrow.up.right")
                            .foregroundStyle(ParkTheme.moss)
                    }
                    .padding(16)
                    .background(ParkCardBackground())
                }
            }
        }
    }
}

struct FeaturedParksSection: View {
    let parks: [ParkFeature]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeader(eyebrow: "Explore", title: "Featured parks from the movement")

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
                            RemoteParkImage(url: park.imageURL, colors: park.colors)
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
            SectionHeader(eyebrow: "Visit Wisely", title: "Responsible practices the site emphasizes")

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

struct ForestCampaignSection: View {
    let campaign: ForestCampaign

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(eyebrow: campaign.eyebrow, title: campaign.title)

            VStack(alignment: .leading, spacing: 16) {
                AsyncImage(url: campaign.heroImageURL) { phase in
                    switch phase {
                    case let .success(image):
                        image
                            .resizable()
                            .scaledToFill()
                    case .failure, .empty:
                        LinearGradient(
                            colors: [ParkTheme.ink, ParkTheme.moss, ParkTheme.rust.opacity(0.9)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .overlay(alignment: .bottomLeading) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("SAVEUSFS")
                                    .font(.caption.weight(.heavy))
                                    .tracking(2)
                                Text("Our forests are being taken.")
                                    .font(.title2.weight(.black))
                            }
                            .foregroundStyle(.white)
                            .padding(18)
                        }
                    @unknown default:
                        EmptyView()
                    }
                }
                .frame(height: 190)
                .clipShape(RoundedRectangle(cornerRadius: 26, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 26, style: .continuous)
                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                )

                Text(campaign.subtitle)
                    .font(.headline)
                    .foregroundStyle(.white)

                Text(campaign.urgencyLine)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.82))

                HStack(spacing: 10) {
                    ForEach(campaign.metrics) { metric in
                        VStack(alignment: .leading, spacing: 3) {
                            Text(metric.value)
                                .font(.title3.weight(.heavy))
                                .foregroundStyle(.white)
                            Text(metric.label.uppercased())
                                .font(.caption2.weight(.bold))
                                .tracking(1.3)
                                .foregroundStyle(ParkTheme.sand.opacity(0.92))
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(12)
                        .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                    }
                }

                VStack(spacing: 10) {
                    ForEach(campaign.developments) { development in
                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "pine.tree.fill")
                                .font(.headline)
                                .foregroundStyle(ParkTheme.sand)
                                .padding(.top, 2)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(development.title)
                                    .font(.headline)
                                    .foregroundStyle(.white)

                                Text(development.detail)
                                    .font(.footnote)
                                    .foregroundStyle(.white.opacity(0.76))
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(14)
                        .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                    }
                }

                VStack(spacing: 10) {
                    ForEach(campaign.actionLinks) { action in
                        Link(destination: action.url) {
                            HStack(spacing: 12) {
                                Image(systemName: action.symbol)
                                    .foregroundStyle(ParkTheme.ink)
                                    .frame(width: 40, height: 40)
                                    .background(ParkTheme.sand, in: RoundedRectangle(cornerRadius: 14, style: .continuous))

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(action.title)
                                        .font(.headline)
                                        .foregroundStyle(.white)

                                    Text(action.subtitle)
                                        .font(.subheadline)
                                        .foregroundStyle(.white.opacity(0.74))
                                }

                                Spacer()

                                Image(systemName: "arrow.up.right")
                                    .foregroundStyle(ParkTheme.sand)
                            }
                            .padding(14)
                            .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                        }
                    }
                }
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 30, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.09, green: 0.15, blue: 0.13),
                                Color(red: 0.13, green: 0.22, blue: 0.17),
                                Color(red: 0.20, green: 0.18, blue: 0.12)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 30, style: .continuous)
                    .stroke(Color.white.opacity(0.08), lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.16), radius: 20, y: 12)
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

            Text("The website introduces the cause. This app extends it by keeping the most useful pieces close at hand: featured parks, responsible visitation guidance, the movement’s origin story, and fast paths back into action.")
                .font(.body)
                .foregroundStyle(.white.opacity(0.82))

            Text("That keeps the experience feeling like the same organization in a native format, instead of a generic app that just happens to share the name.")
                .font(.body.weight(.medium))
                .foregroundStyle(.white)

            AsyncImage(url: campaign.altNPSLogoURL) { phase in
                switch phase {
                case let .success(image):
                    image
                        .resizable()
                        .scaledToFit()
                case .failure, .empty:
                    Label("AltNPS", systemImage: "tree.fill")
                        .font(.title3.weight(.bold))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                @unknown default:
                    EmptyView()
                }
            }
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

struct SocialSection: View {
    let campaign: CampaignContent

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeader(eyebrow: "Stay Connected", title: "Use the same social channels as the website")

            ForEach(campaign.socialLinks) { link in
                Link(destination: link.url) {
                    HStack(spacing: 14) {
                        Image(systemName: link.symbol)
                            .font(.system(size: 28))
                            .foregroundStyle(.white)
                            .frame(width: 54, height: 54)
                            .background(link.title == "Facebook" ? ParkTheme.ink : ParkTheme.rust, in: RoundedRectangle(cornerRadius: 18, style: .continuous))

                        VStack(alignment: .leading, spacing: 4) {
                            Text(link.title)
                                .font(.headline)
                                .foregroundStyle(ParkTheme.ink)
                            Text(link.subtitle)
                                .font(.subheadline)
                                .foregroundStyle(ParkTheme.ink.opacity(0.72))
                        }

                        Spacer()

                        Image(systemName: "arrow.up.right")
                            .foregroundStyle(ParkTheme.moss)
                    }
                    .padding(16)
                    .background(ParkCardBackground())
                }
            }
        }
    }
}

struct MetricPill: View {
    let value: String
    let label: String

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value)
                .font(.headline.weight(.heavy))
            Text(label.uppercased())
                .font(.caption2.weight(.bold))
                .tracking(1.2)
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

struct RemoteParkImage: View {
    let url: URL
    let colors: [Color]

    var body: some View {
        AsyncImage(url: url) { image in
            image
                .resizable()
                .scaledToFill()
        } placeholder: {
            LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
        }
        .overlay {
            LinearGradient(
                colors: [Color.black.opacity(0.1), Color.black.opacity(0.4)],
                startPoint: .top,
                endPoint: .bottom
            )
        }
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
