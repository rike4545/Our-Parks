//
//  ContentView.swift
//  Our Parks
//
//  Created by Bryan on 4/6/26.
//

import SwiftUI

struct ContentView: View {
    @State private var savedParks = SavedParksStore()
    @State private var tripPlan = TripPlanStore()
    @State private var selectedTab: AppTab = .home

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tag(AppTab.home)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            ParksDirectoryView(
                savedParks: savedParks,
                tripPlan: tripPlan,
                showPlanner: { selectedTab = .planner }
            )
                .tag(AppTab.parks)
                .tabItem {
                    Label("Parks", systemImage: "map.fill")
                }

            VisitPlannerView(savedParks: savedParks, tripPlan: tripPlan)
                .tag(AppTab.planner)
                .tabItem {
                    Label("Planner", systemImage: "checklist")
                }

            DiscountsView()
                .tag(AppTab.discounts)
                .tabItem {
                    Label("Discounts", systemImage: "ticket.fill")
                }
        }
        .tint(ParkTheme.moss)
        .toolbarBackground(.visible, for: .tabBar)
        .toolbarBackground(Color.white.opacity(0.95), for: .tabBar)
    }
}

#Preview {
    ContentView()
}
