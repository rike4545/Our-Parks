//
//  HomeView.swift
//  Our Parks
//
//  Created by Codex on 4/6/26.
//

import SwiftUI

struct HomeView: View {
    private let campaign = CampaignContent.current
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var hasAppeared = false

    var body: some View {
        NavigationStack {
            ScrollView {
                CenteredContent(maxWidth: 880) {
                    VStack(alignment: .leading, spacing: 28) {
                        HeroSection(campaign: campaign)
                            .offset(y: hasAppeared ? 0 : 18)
                            .opacity(hasAppeared ? 1 : 0.7)
                        QuickActionsSection(actions: campaign.actions)
                            .offset(y: hasAppeared ? 0 : 24)
                            .opacity(hasAppeared ? 1 : 0)
                        FeaturedParksSection(parks: campaign.featuredParks)
                            .offset(y: hasAppeared ? 0 : 32)
                            .opacity(hasAppeared ? 1 : 0)
                        StewardshipSection(principles: campaign.principles)
                            .offset(y: hasAppeared ? 0 : 40)
                            .opacity(hasAppeared ? 1 : 0)
                        ImpactSection(stats: campaign.stats)
                            .offset(y: hasAppeared ? 0 : 48)
                            .opacity(hasAppeared ? 1 : 0)
                        ForestCampaignSection(campaign: campaign.forestCampaign)
                            .offset(y: hasAppeared ? 0 : 52)
                            .opacity(hasAppeared ? 1 : 0)
                        StorySection(campaign: campaign)
                            .offset(y: hasAppeared ? 0 : 56)
                            .opacity(hasAppeared ? 1 : 0)
                        SocialSection(campaign: campaign)
                            .offset(y: hasAppeared ? 0 : 64)
                            .opacity(hasAppeared ? 1 : 0)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 24)
                    .padding(.bottom, 28)
                }
            }
            .safeAreaInset(edge: .bottom) {
                Color.clear
                    .frame(height: 88)
            }
            .background(ParkTheme.background.ignoresSafeArea())
            .navigationTitle("Our Parks")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.hidden, for: .navigationBar)
            .onAppear {
                let animation: Animation? = reduceMotion ? nil : .spring(response: 0.75, dampingFraction: 0.88)
                withAnimation(animation) {
                    hasAppeared = true
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
