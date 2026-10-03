//
//  ContentView.swift
//  Our Parks
//
//  Created by Bryan on 4/6/26.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab: AppTab = .home

    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Home", systemImage: "house.fill", value: .home) {
                HomeView()
            }

            Tab("Parks", systemImage: "map.fill", value: .parks) {
                ParksDirectoryView(showPlanner: { selectedTab = .planner })
            }

            Tab("Planner", systemImage: "checklist", value: .planner) {
                VisitPlannerView()
            }

            Tab("Discounts", systemImage: "ticket.fill", value: .discounts) {
                DiscountsView()
            }
        }
        .tabBarMinimizeBehavior(.onScrollDown)
        .tint(ParkTheme.moss)
        // The palette is hand-tuned for light backgrounds; keep system controls
        // (DatePicker, TextEditor) legible until a dark palette exists.
        .preferredColorScheme(.light)
    }
}

#Preview {
    ContentView()
        .environment(SavedParksStore())
        .environment(TripPlanStore())
        .environment(EasterEggStore())
}
