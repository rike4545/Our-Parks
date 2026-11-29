//
//  DiscountsView.swift
//  Our Parks
//
//  Created by Codex on 6/5/26.
//

import SwiftUI

struct DiscountsView: View {
    private let savingsHub = DiscountsContent.current
    @State private var isWide = false

    private var columns: [GridItem] {
        isWide
            ? [GridItem(.flexible(), spacing: 16), GridItem(.flexible(), spacing: 16)]
            : [GridItem(.flexible())]
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                CenteredContent(maxWidth: isWide ? 1100 : 760) {
                    VStack(alignment: .leading, spacing: 20) {
                        SavingsHeroCard(savingsHub: savingsHub)
                        FreeEntryDaysCard(events: savingsHub.freeEntryDays)

                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(savingsHub.categories) { category in
                                SavingsCategoryCard(category: category)
                            }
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
            .navigationTitle("Discounts")
        }
    }
}

private struct SavingsHeroCard: View {
    let savingsHub: DiscountsContent

    private var offerCount: Int {
        savingsHub.categories.reduce(0) { $0 + $1.offers.count }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("SAVE SMART")
                        .font(.caption.weight(.bold))
                        .tracking(1.6)
                        .foregroundStyle(ParkTheme.moss)

                    Text(savingsHub.title)
                        .font(.system(.title2, design: .rounded, weight: .black))
                        .foregroundStyle(ParkTheme.ink)

                    Text(savingsHub.subtitle)
                        .font(.subheadline)
                        .foregroundStyle(ParkTheme.ink.opacity(0.75))
                }

                Spacer(minLength: 16)

                Image(systemName: "ticket.fill")
                    .font(.system(size: 38))
                    .foregroundStyle(ParkTheme.rust)
                    .padding(14)
                    .background(Color.white.opacity(0.72), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            }

            GlassEffectContainer(spacing: 10) {
                HStack(spacing: 10) {
                    MetricPill(value: "\(savingsHub.categories.count)", label: "groups")
                    MetricPill(value: "\(offerCount)", label: "links")
                    MetricPill(value: "2026", label: "free days")
                }
            }

            Text(savingsHub.note)
                .font(.footnote)
                .foregroundStyle(ParkTheme.ink.opacity(0.7))
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(22)
        .background(
            ZStack(alignment: .bottomTrailing) {
                ParkCardBackground(cornerRadius: 30)

                Circle()
                    .fill(ParkTheme.rust.opacity(0.12))
                    .frame(width: 140, height: 140)
                    .offset(x: 34, y: 32)
            }
        )
    }
}

private struct FreeEntryDaysCard: View {
    let events: [DiscountEvent]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeader(eyebrow: "Fee-Free Days", title: "2026 National Park Service entrance-free dates")

            Text("On these dates, U.S. citizens and residents enter fee-charging national park sites free. Camping, reservation and timed-entry fees still apply. The Park Service hasn't posted its 2027 dates yet.")
                .font(.subheadline)
                .foregroundStyle(ParkTheme.ink.opacity(0.72))

            VStack(spacing: 10) {
                ForEach(events) { event in
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(event.title)
                                .font(.headline)
                                .foregroundStyle(ParkTheme.ink)

                            Text(event.dateLabel)
                                .font(.subheadline)
                                .foregroundStyle(ParkTheme.ink.opacity(0.72))
                        }

                        Spacer()

                        Image(systemName: "calendar")
                            .foregroundStyle(ParkTheme.moss)
                    }
                    .padding(14)
                    .background(Color.white.opacity(0.64), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
            }
        }
        .padding(18)
        .background(ParkCardBackground())
    }
}

private struct SavingsCategoryCard: View {
    let category: DiscountCategory

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: category.symbol)
                    .font(.title3)
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(
                        LinearGradient(colors: category.colors, startPoint: .topLeading, endPoint: .bottomTrailing),
                        in: RoundedRectangle(cornerRadius: 14, style: .continuous)
                    )

                VStack(alignment: .leading, spacing: 4) {
                    Text(category.title)
                        .font(.title3.weight(.bold))
                        .foregroundStyle(ParkTheme.ink)

                    Text(category.subtitle)
                        .font(.subheadline)
                        .foregroundStyle(ParkTheme.ink.opacity(0.72))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            VStack(spacing: 12) {
                ForEach(category.offers) { offer in
                    SavingsOfferCard(offer: offer)
                }
            }
        }
        .padding(18)
        .background(ParkCardBackground())
    }
}

private struct SavingsOfferCard: View {
    let offer: DiscountOffer

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 10) {
                VStack(alignment: .leading, spacing: 5) {
                    Text(offer.title)
                        .font(.headline)
                        .foregroundStyle(ParkTheme.ink)

                    Text(offer.subtitle)
                        .font(.subheadline)
                        .foregroundStyle(ParkTheme.ink.opacity(0.74))
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 10)

                Text(offer.badge)
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 7)
                    .background(ParkTheme.sand.opacity(0.95), in: Capsule())
                    .foregroundStyle(ParkTheme.ink)
            }

            Text(offer.detail)
                .font(.footnote)
                .foregroundStyle(ParkTheme.ink.opacity(0.72))
                .fixedSize(horizontal: false, vertical: true)

            if let code = offer.code {
                LabeledContent("Code", value: code)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(ParkTheme.rust)
            }

            Link(destination: offer.url) {
                Label(offer.linkTitle, systemImage: "arrow.up.right")
                    .font(.subheadline.weight(.semibold))
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(HeroButtonStyle(fill: ParkTheme.moss, foreground: .white))
        }
        .padding(16)
        .background(Color.white.opacity(0.66), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

#Preview {
    DiscountsView()
}

private struct DiscountsContent {
    let title: String
    let subtitle: String
    let note: String
    let categories: [DiscountCategory]
    let freeEntryDays: [DiscountEvent]

    static let current = DiscountsContent(
        title: "Park passes, savings, and useful offers",
        subtitle: "One place for official fee savings, entry-pass shortcuts, and the partner links already used across the app.",
        note: "No commercial coupon codes or referral promos are active in this build. This screen focuses on vetted savings paths and keeps shop links separate from park-entry guidance.",
        categories: [
            DiscountCategory(
                title: "Official entry passes",
                subtitle: "Best for recurring park visits and faster trip prep.",
                symbol: "parkingsign.circle.fill",
                colors: [Color(red: 0.29, green: 0.44, blue: 0.31), Color(red: 0.75, green: 0.84, blue: 0.63)],
                offers: [
                    DiscountOffer(
                        title: "America the Beautiful Annual Pass",
                        subtitle: "One annual pass for national parks and federal recreation lands.",
                        detail: "$80 a year for U.S. citizens and residents. Since January 1, 2026, nonresidents pay $250 for the annual pass.",
                        badge: "$80 residents",
                        code: nil,
                        linkTitle: "Open USGS pass store",
                        url: URL(string: "https://store.usgs.gov/pass")!
                    ),
                    DiscountOffer(
                        title: "Digital pass options",
                        subtitle: "Buy a qualifying pass online before your trip.",
                        detail: "Use the official USGS and Recreation.gov pass flow when you want something ready before you arrive.",
                        badge: "Official",
                        code: nil,
                        linkTitle: "View digital pass info",
                        url: URL(string: "https://store.usgs.gov/")!
                    ),
                    DiscountOffer(
                        title: "Passes overview",
                        subtitle: "Compare annual, lifetime, and special-eligibility passes.",
                        detail: "National Park Service overview of which interagency pass fits your travel pattern best.",
                        badge: "Planning",
                        code: nil,
                        linkTitle: "Read NPS pass guide",
                        url: URL(string: "https://www.nps.gov/findapark/passes.htm")!
                    )
                ]
            ),
            DiscountCategory(
                title: "Eligibility-based savings",
                subtitle: "Free or reduced-cost options worth checking before you pay a gate fee.",
                symbol: "checkmark.seal.fill",
                colors: [Color(red: 0.21, green: 0.39, blue: 0.51), Color(red: 0.72, green: 0.84, blue: 0.87)],
                offers: [
                    DiscountOffer(
                        title: "Senior Pass",
                        subtitle: "For U.S. citizens or residents age 62+.",
                        detail: "Includes the lower-cost annual option and the lifetime pass, depending on how often you visit.",
                        badge: "62+",
                        code: nil,
                        linkTitle: "See senior pass details",
                        url: URL(string: "https://www.nps.gov/planyourvisit/passes.htm?mod=article_inline")!
                    ),
                    DiscountOffer(
                        title: "Access Pass",
                        subtitle: "For visitors with permanent disabilities.",
                        detail: "Official lifetime access pass with eligibility documentation handled through the federal pass program.",
                        badge: "Lifetime",
                        code: nil,
                        linkTitle: "Open Access Pass",
                        url: URL(string: "https://store.usgs.gov/access-pass")!
                    ),
                    DiscountOffer(
                        title: "Military and veteran passes",
                        subtitle: "Free options for current military, veterans, and Gold Star families.",
                        detail: "Check official eligibility rules before travel so you know whether to obtain the pass in person or online.",
                        badge: "Free",
                        code: nil,
                        linkTitle: "Review eligibility",
                        url: URL(string: "https://www.nps.gov/planyourvisit/passes.htm?mod=article_inline")!
                    ),
                    DiscountOffer(
                        title: "4th grade and volunteer passes",
                        subtitle: "Free passes for eligible students and federal recreation volunteers.",
                        detail: "Every Kid Outdoors and 250-hour volunteer pass details can materially reduce family visit costs.",
                        badge: "Free",
                        code: nil,
                        linkTitle: "See qualifying passes",
                        url: URL(string: "https://www.nps.gov/planyourvisit/passes.htm?mod=article_inline")!
                    )
                ]
            ),
            DiscountCategory(
                title: "Partner and gear links",
                subtitle: "Non-discount extras kept separate from official pass savings.",
                symbol: "bag.fill",
                colors: [Color(red: 0.60, green: 0.35, blue: 0.24), Color(red: 0.92, green: 0.76, blue: 0.58)],
                offers: [
                    DiscountOffer(
                        title: "Our Parks shop",
                        subtitle: "Merch and support purchases tied to the existing legacy site.",
                        detail: "Not a coupon destination today, but centralized here so future partner offers or codes only need one content edit.",
                        badge: "Partner",
                        code: nil,
                        linkTitle: "Visit shop",
                        url: URL(string: "https://shop.ourparks.org/")!
                    )
                ]
            )
        ],
        freeEntryDays: [
            DiscountEvent(title: "Presidents Day", dateLabel: "February 16, 2026"),
            DiscountEvent(title: "Memorial Day", dateLabel: "May 25, 2026"),
            DiscountEvent(title: "Flag Day", dateLabel: "June 14, 2026"),
            DiscountEvent(title: "Independence Day weekend", dateLabel: "July 3-5, 2026"),
            DiscountEvent(title: "National Park Service birthday", dateLabel: "August 25, 2026"),
            DiscountEvent(title: "Constitution Day", dateLabel: "September 17, 2026"),
            DiscountEvent(title: "Theodore Roosevelt's birthday", dateLabel: "October 27, 2026"),
            DiscountEvent(title: "Veterans Day", dateLabel: "November 11, 2026")
        ]
    )
}

private struct DiscountCategory: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let symbol: String
    let colors: [Color]
    let offers: [DiscountOffer]
}

private struct DiscountOffer: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let detail: String
    let badge: String
    let code: String?
    let linkTitle: String
    let url: URL
}

private struct DiscountEvent: Identifiable {
    let id = UUID()
    let title: String
    let dateLabel: String
}
