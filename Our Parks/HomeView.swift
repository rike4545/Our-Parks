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
    @State private var logoTapCount = 0
    @State private var isShowingSecretTrails = false
    @State private var rainingEmoji: String?

    var body: some View {
        NavigationStack {
            ScrollView {
                CenteredContent(maxWidth: 880) {
                    VStack(alignment: .leading, spacing: 28) {
                        HeroSection(campaign: campaign, onLogoTapped: registerLogoTap)
                            .entrance(hasAppeared, offset: 18, startOpacity: 0.7)
                        QuickActionsSection(actions: campaign.actions)
                            .entrance(hasAppeared, offset: 24)
                        FeaturedParksSection(parks: campaign.featuredParks)
                            .entrance(hasAppeared, offset: 32)
                        StewardshipSection(principles: campaign.principles)
                            .entrance(hasAppeared, offset: 40)
                        ImpactSection(stats: campaign.stats)
                            .entrance(hasAppeared, offset: 48)
                        ForestCampaignSection(campaign: campaign.forestCampaign)
                            .entrance(hasAppeared, offset: 52)
                        StorySection(campaign: campaign)
                            .entrance(hasAppeared, offset: 56)
                        SocialSection(campaign: campaign)
                            .entrance(hasAppeared, offset: 64)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 24)
                }
            }
            .background(ParkTheme.background.ignoresSafeArea())
            .navigationTitle("Our Parks")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarPinnedTrailing) {
                    ShareLink(
                        item: URL(string: "https://ourparks.org/")!,
                        subject: Text("Our Parks"),
                        message: Text(campaign.title)
                    ) {
                        Label("Share Our Parks", systemImage: "square.and.arrow.up")
                    }
                }

                ToolbarOverflowMenu {
                    Link(destination: URL(string: "https://ourparks.org/")!) {
                        Label("Open ourparks.org", systemImage: "safari")
                    }
                    Link(destination: URL(string: "https://ourparks.org/attacks")!) {
                        Label("Policy attacks", systemImage: "exclamationmark.shield")
                    }
                    Link(destination: URL(string: "https://ourparks.org/contact")!) {
                        Label("Contact the movement", systemImage: "paperplane")
                    }
                }
            }
            .sheet(isPresented: $isShowingSecretTrails) {
                SecretTrailsSheet()
            }
            .sensoryFeedback(.impact(weight: .light), trigger: logoTapCount) { _, newValue in
                newValue > 0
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

    private func registerLogoTap() {
        logoTapCount += 1
        guard logoTapCount >= 5 else { return }

        logoTapCount = 0
        eggs.discover(.logoTaps)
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
