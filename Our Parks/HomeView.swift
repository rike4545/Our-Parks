//
//  HomeView.swift
//  Our Parks
//
//  Created by Codex on 4/6/26.
//

import SwiftUI

struct HomeView: View {
    private let campaign = CampaignContent.current
    @Environment(EasterEggStore.self) private var eggs
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var hasAppeared = false
    @State private var legacyTapCount = 0
    @State private var showsLegacySite = false
    @State private var isShowingSecretTrails = false
    @State private var rainingEmoji: String?

    var body: some View {
        NavigationStack {
            ScrollView {
                CenteredContent(maxWidth: 880) {
                    Group {
                        if showsLegacySite {
                            LegacySiteHome(
                                exitLegacyMode: {
                                    withAnimation(.spring(response: 0.55, dampingFraction: 0.88)) {
                                        showsLegacySite = false
                                        legacyTapCount = 0
                                    }
                                }
                            )
                            .transition(.asymmetric(insertion: .opacity.combined(with: .scale(scale: 0.98)), removal: .opacity))
                        } else {
                            VStack(alignment: .leading, spacing: 28) {
                                HeroSection(
                                    campaign: campaign,
                                    onBrandTap: registerLegacyTap,
                                    onBrandLongPress: revealSecretTrails
                                )
                                .entrance(hasAppeared, offset: 18, startOpacity: 0.7)
                                ViewThatFits(in: .horizontal) {
                                    HStack(alignment: .top, spacing: 24) {
                                        QuickActionsSection(actions: campaign.actions)
                                            .frame(maxWidth: .infinity, alignment: .topLeading)
                                        FeaturedParksSection(parks: campaign.featuredParks)
                                            .frame(maxWidth: .infinity, alignment: .topLeading)
                                    }
                                    VStack(alignment: .leading, spacing: 28) {
                                        QuickActionsSection(actions: campaign.actions)
                                        FeaturedParksSection(parks: campaign.featuredParks)
                                    }
                                }
                                .entrance(hasAppeared, offset: 24)
                                AdMobNativeAdSection()
                                StewardshipSection(principles: campaign.principles)
                                    .entrance(hasAppeared, offset: 40)
                                ImpactSection(stats: campaign.stats)
                                    .entrance(hasAppeared, offset: 48)
                                StorySection(campaign: campaign)
                                    .entrance(hasAppeared, offset: 56)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 24)
                }
            }
            .background((showsLegacySite ? LegacyParkTheme.background : ParkTheme.background).ignoresSafeArea())
            .navigationTitle("Our Parks")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarPinnedTrailing) {
                    ShareLink(
                        item: "Our Parks: \(campaign.title)",
                        subject: Text("Our Parks")
                    ) {
                        Label("Share Our Parks", systemImage: "square.and.arrow.up")
                    }
                }
            }
            .sheet(isPresented: $isShowingSecretTrails) {
                SecretTrailsSheet()
            }
            .sensoryFeedback(.impact(weight: .light), trigger: legacyTapCount) { _, newValue in
                newValue > 0
            }
            .sensoryFeedback(.success, trigger: showsLegacySite) { _, newValue in
                newValue
            }
            .sensoryFeedback(.success, trigger: isShowingSecretTrails) { _, newValue in
                newValue
            }
            .onAppear {
                let animation: Animation? = reduceMotion ? nil : .spring(response: 0.75, dampingFraction: 0.88)
                withAnimation(animation) {
                    hasAppeared = true
                }
            }
        }
        .emojiRain($rainingEmoji)
    }

    private func registerLegacyTap() {
        legacyTapCount += 1

        guard legacyTapCount >= 5 else { return }

        eggs.discover(.legacySite)
        withAnimation(.spring(response: 0.55, dampingFraction: 0.86)) {
            showsLegacySite = true
        }
    }

    private func revealSecretTrails() {
        eggs.discover(.logoHold)
        rainingEmoji = CivicPartner.pizzaToThePolls.emoji
        isShowingSecretTrails = true
    }
}

private extension View {
    func entrance(_ hasAppeared: Bool, offset: CGFloat, startOpacity: Double = 0) -> some View {
        self
            .offset(y: hasAppeared ? 0 : offset)
            .opacity(hasAppeared ? 1 : startOpacity)
    }
}

#Preview {
    HomeView()
        .environment(EasterEggStore())
}
