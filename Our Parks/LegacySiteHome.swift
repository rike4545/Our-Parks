//
//  LegacySiteHome.swift
//  Our Parks
//
//  Created by Codex on 5/13/26.
//

import SwiftUI

struct LegacySiteHome: View {
    let exitLegacyMode: () -> Void

    private let parks = [
        LegacyParkCard(name: "Arches", assetName: "LegacyArches"),
        LegacyParkCard(name: "Zion", assetName: "LegacyZion"),
        LegacyParkCard(name: "Yosemite", assetName: "LegacyYosemite"),
        LegacyParkCard(name: "Mt. Rainier", assetName: "LegacyRainier")
    ]

    private let practices = [
        ("Leave No Trace", "leaf.fill"),
        ("Stick to the Path", "figure.hiking"),
        ("Education", "book.closed.fill"),
        ("Reduce Waste", "arrow.3.trianglepath"),
        ("Camp Responsibly", "tent.fill"),
        ("Lead by Example", "person.2.fill")
    ]

    private let stats = [
        // NPS visitation release, March 13, 2026 (calendar year 2025).
        ImpactStat(value: "323,014,305", label: "Recreation visits in 2025"),
        ImpactStat(value: "1,386,749,187", label: "Recreation visitor hours in 2025"),
        ImpactStat(value: "13,016,577", label: "Overnight stays in 2025")
    ]

    private let shopURL = URL(string: "https://shop.ourparks.org/")!
    private let facebookURL = URL(string: "https://www.facebook.com/AltUSNationalParkService")!
    private let donationURL = URL(string: "https://secure.actblue.com/donate/dccc-ads-gs-2026?amount=25&refcode=ads_mw_gs_d2d_acq_national_evergreen0126&gad_source=1&gad_campaignid=23436882474&gbraid=0AAAAADfNa3Sg2jk6ok_D5fgPJ4Bz2ftYD&gclid=CjwKCAjwwpDQBhAuEiwAa-4WoxvuRuFsldSFO0rpi1OJlgnP4pvOP6pmUCgNJxsECBurfOnIs3JFZxoCUwEQAvD_BwE")!
    private let noKingsURL = URL(string: "https://www.nokings.org/")!
    private let noKingsShareMessage = "Find a No Kings event, learn more, and share the civic action at nokings.org."

    var body: some View {
        VStack(alignment: .leading, spacing: 28) {
            legacyHero
            legacyAbout
            legacyParks
            legacyPractices
            lovedToDeath
            altNPS
            legacyLinks
            LegacyImpactSection(stats: stats)
        }
        .foregroundStyle(LegacyParkTheme.ink)
    }

    private var legacyHero: some View {
        GeometryReader { proxy in
            let width = proxy.size.width

            ZStack(alignment: .bottomLeading) {
                Image("LegacyHeroBackground")
                    .resizable()
                    .scaledToFill()
                    .frame(width: width, height: 560)
                    .clipped()

                LinearGradient(
                    colors: [.black.opacity(0.18), .black.opacity(0.78)],
                    startPoint: .top,
                    endPoint: .bottom
                )

                VStack(alignment: .leading, spacing: 18) {
                    HStack(alignment: .top) {
                        Image("LegacyHeroLogo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 112)
                            .rotationEffect(.degrees(7))
                            .accessibilityLabel("Our Parks legacy logo")

                        Spacer(minLength: 12)

                        Button(action: exitLegacyMode) {
                            Image(systemName: "xmark")
                                .font(.headline.weight(.bold))
                                .frame(width: 38, height: 38)
                                .background(.white.opacity(0.9), in: Circle())
                                .foregroundStyle(LegacyParkTheme.ink)
                        }
                        .accessibilityLabel("Exit legacy mode")
                    }

                    Text("A Message For")
                        .font(.system(size: min(width * 0.085, 32), weight: .black, design: .rounded))
                        .foregroundStyle(LegacyParkTheme.sun)
                        .lineLimit(1)
                        .minimumScaleFactor(0.82)

                    Text("President Trump")
                        .font(.system(size: min(width * 0.105, 42), weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                        .lineLimit(2)
                        .minimumScaleFactor(0.68)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("The original Our Parks campaign voice returns here: a direct pledge to protect national parks, defend public lands, and keep collective advocacy visible.")
                        .font(.headline)
                        .foregroundStyle(.white.opacity(0.9))
                        .fixedSize(horizontal: false, vertical: true)

                    Text("Your vote is your voice.")
                        .font(.title3.weight(.heavy))
                        .foregroundStyle(LegacyParkTheme.sun)

                    HStack(spacing: 10) {
                        Link(destination: noKingsURL) {
                            Label("No Kings", systemImage: "flag.fill")
                                .font(.headline.weight(.heavy))
                                .lineLimit(1)
                                .minimumScaleFactor(0.78)
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(LegacyHeroActionStyle(fill: LegacyParkTheme.sun, foreground: LegacyParkTheme.ink))

                        ShareLink(
                            item: noKingsURL,
                            subject: Text("No Kings"),
                            message: Text(noKingsShareMessage)
                        ) {
                            Label("Share", systemImage: "square.and.arrow.up")
                                .font(.headline.weight(.heavy))
                                .lineLimit(1)
                                .minimumScaleFactor(0.78)
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(LegacyHeroActionStyle(fill: .white.opacity(0.92), foreground: LegacyParkTheme.ink))
                    }

                    ViewThatFits(in: .horizontal) {
                        HStack(spacing: 10) {
                            LegacyPill(title: "Park Pledge", symbol: "signature")
                            LegacyPill(title: "Attacks", symbol: "exclamationmark.shield.fill")
                        }

                        VStack(alignment: .leading, spacing: 10) {
                            LegacyPill(title: "Park Pledge", symbol: "signature")
                            LegacyPill(title: "Attacks", symbol: "exclamationmark.shield.fill")
                        }
                    }
                }
                .padding(22)
                .frame(width: width, alignment: .leading)
            }
            .frame(width: width, height: 560)
            .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
            .shadow(color: .black.opacity(0.18), radius: 24, y: 12)
        }
        .frame(height: 560)
    }

    private var legacyAbout: some View {
        VStack(alignment: .leading, spacing: 12) {
            LegacyHeader(eyebrow: "About Us", title: "We are Our Parks")

            Text("Our Parks is about enjoying beautiful parks the right way: experiencing their wonder while helping them remain healthy for everyone who comes next.")
                .font(.body)
                .foregroundStyle(LegacyParkTheme.ink.opacity(0.76))
        }
        .padding(20)
        .background(LegacyParkTheme.card, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
    }

    private var legacyParks: some View {
        VStack(alignment: .leading, spacing: 14) {
            LegacyHeader(eyebrow: "Explore", title: "Original featured parks")

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(parks) { park in
                        VStack(alignment: .leading, spacing: 10) {
                            Image(park.assetName)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 214, height: 132)
                                .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                                .overlay {
                                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                                        .stroke(.white, lineWidth: 6)
                                }

                            Text(park.name)
                                .font(.headline.weight(.heavy))
                                .foregroundStyle(LegacyParkTheme.forest)
                        }
                        .frame(width: 214, alignment: .leading)
                    }
                }
                .padding(.vertical, 4)
                .padding(.trailing, 20)
            }
        }
    }

    private var legacyPractices: some View {
        VStack(alignment: .leading, spacing: 16) {
            LegacyHeader(eyebrow: "Sustainable", title: "Visitation")

            Text("Discover the beauty of national parks responsibly. Small choices, repeated by many visitors, protect trails, wildlife, water, and quiet places.")
                .font(.body)
                .foregroundStyle(LegacyParkTheme.ink.opacity(0.76))

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(practices, id: \.0) { practice in
                    VStack(spacing: 10) {
                        Image(systemName: practice.1)
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(LegacyParkTheme.forest)
                            .frame(width: 50, height: 50)
                            .background(LegacyParkTheme.sun.opacity(0.32), in: Circle())

                        Text(practice.0)
                            .font(.subheadline.weight(.heavy))
                            .multilineTextAlignment(.center)
                            .foregroundStyle(LegacyParkTheme.ink)
                            .frame(maxWidth: .infinity)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, minHeight: 116)
                    .background(.white.opacity(0.72), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
            }
        }
        .padding(20)
        .background(LegacyParkTheme.card, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
    }

    private var lovedToDeath: some View {
        VStack(alignment: .leading, spacing: 14) {
            LegacyHeader(eyebrow: "Our Parks", title: "Are being loved to death")

            Text("High visitation is part of the parks story now. The easter egg restores the original reminder: love parks wisely, plan ahead, and advocate for policies that keep fragile places intact.")
                .font(.body)
                .foregroundStyle(LegacyParkTheme.ink.opacity(0.78))

            HStack(spacing: 12) {
                LegacyInfoTile(title: "How to Help", detail: "Learn, share, volunteer, and keep public lands in the civic conversation.", symbol: "hands.sparkles.fill")
                LegacyInfoTile(title: "Plan a Visit", detail: "Use planning as stewardship before the trailhead ever comes into view.", symbol: "map.fill")
            }
        }
        .padding(20)
        .background(LegacyParkTheme.forest, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        .foregroundStyle(.white)
    }

    private var altNPS: some View {
        ZStack(alignment: .bottomLeading) {
            Image("LegacyAltNPSBackground")
                .resizable()
                .scaledToFill()
                .frame(minHeight: 360)
                .grayscale(0.85)
                .clipped()

            LinearGradient(
                colors: [.black.opacity(0.2), .black.opacity(0.82)],
                startPoint: .top,
                endPoint: .bottom
            )

            VStack(alignment: .leading, spacing: 16) {
                Image("LegacyAltNPS")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 112, height: 142)
                    .accessibilityLabel("AltNPS logo")

                LegacyHeader(eyebrow: "Founded by", title: "AltNPS", light: true)

                Text("The site traces Our Parks back to the Alt National Park Service movement: grassroots advocacy for scientific integrity, environmental conservation, and the mission of national parks during moments of policy uncertainty.")
                    .font(.body)
                    .foregroundStyle(.white.opacity(0.86))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(22)
        }
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .shadow(color: .black.opacity(0.16), radius: 22, y: 12)
    }

    private var legacyLinks: some View {
        VStack(alignment: .leading, spacing: 14) {
            LegacyHeader(eyebrow: "Connect", title: "Legacy links")

            Link(destination: noKingsURL) {
                LegacyLinkRow(
                    title: "No Kings",
                    detail: "Find an event, learn more, and share the civic action at nokings.org.",
                    symbol: "flag.fill"
                )
            }

            ShareLink(
                item: noKingsURL,
                subject: Text("No Kings"),
                message: Text(noKingsShareMessage)
            ) {
                LegacyLinkRow(
                    title: "Share No Kings",
                    detail: "Send the No Kings link and information from the easter egg.",
                    symbol: "square.and.arrow.up"
                )
            }

            Link(destination: shopURL) {
                LegacyLinkRow(
                    title: "Our Parks Shop",
                    detail: "Visit the restored campaign shop.",
                    symbol: "bag.fill"
                )
            }

            Link(destination: facebookURL) {
                LegacyLinkRow(
                    title: "Alt National Park Service",
                    detail: "Open the original Facebook community.",
                    symbol: "f.circle.fill"
                )
            }

            Link(destination: donationURL) {
                LegacyLinkRow(
                    title: "Donate",
                    detail: "Open the campaign donation page.",
                    symbol: "heart.fill"
                )
            }
        }
        .padding(20)
        .background(LegacyParkTheme.card, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
    }
}

struct LegacyHeroActionStyle: ButtonStyle {
    let fill: Color
    let foreground: Color

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(fill.opacity(configuration.isPressed ? 0.82 : 1), in: Capsule())
            .foregroundStyle(foreground)
    }
}

struct LegacyImpactSection: View {
    let stats: [ImpactStat]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            LegacyHeader(eyebrow: "Our Parks", title: "By the Numbers")

            Text("The legacy site paired big visitation numbers with a simple responsibility: make each visit count toward preservation, not wear and tear.")
                .font(.body)
                .foregroundStyle(LegacyParkTheme.ink.opacity(0.76))

            ForEach(stats) { stat in
                VStack(alignment: .leading, spacing: 5) {
                    Text(stat.value)
                        .font(.system(.title2, design: .rounded, weight: .black))
                        .foregroundStyle(LegacyParkTheme.forest)
                        .minimumScaleFactor(0.72)

                    Text(stat.label)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(LegacyParkTheme.ink.opacity(0.68))
                }
                .padding(18)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white.opacity(0.72), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            }
        }
        .padding(20)
        .background(LegacyParkTheme.card, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
    }
}

struct LegacyHeader: View {
    let eyebrow: String
    let title: String
    var light = false

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(eyebrow.uppercased())
                .font(.caption.weight(.black))
                .tracking(1.8)
                .foregroundStyle(light ? LegacyParkTheme.sun : LegacyParkTheme.leaf)

            Text(title)
                .font(.title2.weight(.black))
                .foregroundStyle(light ? .white : LegacyParkTheme.forest)
        }
    }
}

struct LegacyPill: View {
    let title: String
    let symbol: String

    var body: some View {
        Label(title, systemImage: symbol)
            .font(.subheadline.weight(.heavy))
            .lineLimit(1)
            .minimumScaleFactor(0.78)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 14)
            .padding(.vertical, 11)
            .background(LegacyParkTheme.sun, in: Capsule())
            .foregroundStyle(LegacyParkTheme.ink)
    }
}

struct LegacyInfoTile: View {
    let title: String
    let detail: String
    let symbol: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: symbol)
                .font(.title3)
                .foregroundStyle(LegacyParkTheme.sun)

            Text(title)
                .font(.headline.weight(.heavy))

            Text(detail)
                .font(.caption.weight(.medium))
                .foregroundStyle(.white.opacity(0.78))
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .frame(maxWidth: .infinity, minHeight: 158, alignment: .topLeading)
        .background(.white.opacity(0.1), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}

struct LegacyLinkRow: View {
    let title: String
    let detail: String
    let symbol: String

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: symbol)
                .font(.title3.weight(.semibold))
                .foregroundStyle(LegacyParkTheme.forest)
                .frame(width: 46, height: 46)
                .background(LegacyParkTheme.sun.opacity(0.36), in: RoundedRectangle(cornerRadius: 14, style: .continuous))

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline.weight(.heavy))
                    .foregroundStyle(LegacyParkTheme.ink)

                Text(detail)
                    .font(.subheadline)
                    .foregroundStyle(LegacyParkTheme.ink.opacity(0.68))
            }

            Spacer()

            Image(systemName: "arrow.up.right")
                .font(.subheadline.weight(.bold))
                .foregroundStyle(LegacyParkTheme.leaf)
        }
        .padding(16)
        .background(.white.opacity(0.72), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}

struct LegacyParkCard: Identifiable {
    let id = UUID()
    let name: String
    let assetName: String
}

enum LegacyParkTheme {
    static let background = LinearGradient(
        colors: [
            Color(red: 0.96, green: 0.94, blue: 0.80),
            Color(red: 0.84, green: 0.89, blue: 0.55),
            Color(red: 0.34, green: 0.53, blue: 0.22)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let ink = Color(red: 0.10, green: 0.18, blue: 0.08)
    static let forest = Color(red: 0.15, green: 0.36, blue: 0.13)
    static let leaf = Color(red: 0.36, green: 0.57, blue: 0.17)
    static let sun = Color(red: 0.94, green: 0.82, blue: 0.23)
    static let card = Color(red: 0.98, green: 0.96, blue: 0.82).opacity(0.88)
}

#Preview {
    ScrollView {
        CenteredContent(maxWidth: 880) {
            LegacySiteHome(exitLegacyMode: {})
                .padding()
        }
    }
    .background(LegacyParkTheme.background)
}
