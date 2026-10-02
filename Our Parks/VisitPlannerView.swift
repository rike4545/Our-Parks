//
//  VisitPlannerView.swift
//  Our Parks
//
//  Created by Codex on 4/6/26.
//

import SwiftUI

struct VisitPlannerView: View {
    @Environment(SavedParksStore.self) private var savedParks
    @Environment(TripPlanStore.self) private var tripPlan
    @Environment(EasterEggStore.self) private var eggs
    @State private var checklist = VisitChecklistStore()
    @State private var isWide = false
    @State private var isConfirmingReset = false
    @State private var rainingEmoji: String?
    private let campaign = CampaignContent.current
    private let parks = CampaignContent.current.directoryParks

    private var isChecklistComplete: Bool { checklist.progress >= 1 }
    private var isElectionDayTrip: Bool { ElectionDay.isElectionDay(tripPlan.targetDate) }

    var body: some View {
        NavigationStack {
            ScrollView {
                CenteredContent(maxWidth: isWide ? 1100 : 760) {
                    if isWide {
                        HStack(alignment: .top, spacing: 20) {
                            plannerMainColumn
                                .frame(maxWidth: .infinity, alignment: .top)

                            plannerSupportColumn
                                .frame(maxWidth: .infinity, alignment: .top)
                        }
                        .padding(20)
                    } else {
                        VStack(alignment: .leading, spacing: 20) {
                            plannerMainColumn
                            plannerSupportColumn
                        }
                        .padding(20)
                    }
                }
                .animation(.smooth, value: isElectionDayTrip)
                .animation(.smooth, value: isChecklistComplete)
            }
            .onGeometryChange(for: Bool.self) { proxy in
                proxy.size.width >= 900
            } action: { newValue in
                isWide = newValue
            }
            .background(ParkTheme.background.ignoresSafeArea())
            .navigationTitle("Visit Planner")
            .toolbarMinimizeBehavior(.onScrollDown, for: .navigationBar)
            .confirmationDialog("Reset your checklist?", isPresented: $isConfirmingReset, titleVisibility: .visible) {
                Button("Reset Checklist", role: .destructive) {
                    checklist.reset()
                }
            } message: {
                Text("Every item will be marked as not done so you can prep for your next trip.")
            }
            .onChange(of: isElectionDayTrip, initial: true) { _, isElectionDay in
                guard isElectionDay, eggs.discover(.electionDay) else { return }
                rainingEmoji = CivicPartner.rockTheVote.emoji
            }
            .onChange(of: isChecklistComplete) { _, isComplete in
                guard isComplete, eggs.discover(.checklistBonus) else { return }
                rainingEmoji = CivicPartner.pizzaToThePolls.emoji
            }
            .sensoryFeedback(.success, trigger: isChecklistComplete) { _, isComplete in
                isComplete
            }
        }
        .emojiRain($rainingEmoji)
    }

    private var plannerMainColumn: some View {
        VStack(alignment: .leading, spacing: 20) {
            PlannerHero(
                progress: checklist.progress,
                parkName: tripPlan.selectedPark(from: parks)?.name
            )

            if let selectedPark = tripPlan.selectedPark(from: parks) {
                PlannerDestinationCard(
                    park: selectedPark,
                    clearSelection: { tripPlan.updateSelectedParkID(nil) }
                )
            }

            if isElectionDayTrip {
                ElectionDayTripCard()
                    .transition(.move(edge: .top).combined(with: .opacity))
            }

            TripPlanCard(
                parks: parks,
                savedParks: savedParks.savedParks(from: parks),
                selectedParkID: tripPlan.selectedParkID,
                targetDate: tripPlan.targetDate,
                notes: tripPlan.notes,
                onParkChanged: tripPlan.updateSelectedParkID,
                onDateChanged: tripPlan.updateDate,
                onNotesChanged: tripPlan.updateNotes,
                onClearNotes: tripPlan.clearNotes
            )
        }
    }

    private var plannerSupportColumn: some View {
        VStack(alignment: .leading, spacing: 20) {
            ProgressCard(progress: checklist.progress)

            VStack(spacing: 12) {
                ForEach(checklist.items) { item in
                    ChecklistRow(
                        item: item,
                        toggle: { checklist.toggle(item.id) }
                    )
                }
            }

            if isChecklistComplete {
                CivicPartnerCard(partner: .rockTheVote, headline: "Bonus item: make a voting plan")
                    .transition(.scale(scale: 0.94).combined(with: .opacity))
            }

            Button("Reset Checklist") {
                isConfirmingReset = true
            }
            .buttonStyle(HeroButtonStyle(fill: ParkTheme.rust, foreground: .white))
            .disabled(checklist.progress == 0)

            AdMobBannerSection()

            Link(destination: URL(string: "https://ourparks.org/contact")!) {
                Label("Contact the movement", systemImage: "paperplane.fill")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(HeroButtonStyle(fill: ParkTheme.ink, foreground: .white))

            Link(destination: campaign.saveUSFSURL) {
                Label("Open SaveUSFS", systemImage: "pine.tree.fill")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(HeroButtonStyle(fill: ParkTheme.rust, foreground: .white))

            Link(destination: campaign.facebookURL) {
                Label("Open Facebook", systemImage: "f.cursive.circle.fill")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(HeroButtonStyle(fill: ParkTheme.moss, foreground: .white))
        }
    }
}

/// Shown when the planned trip lands on Election Day.
struct ElectionDayTripCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 10) {
                Text("🗳️").font(.largeTitle)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 2) {
                    Text("That’s Election Day!")
                        .font(.system(.title3, design: .rounded, weight: .black))
                    Text("Vote first, hike after. The parks will wait for you.")
                        .font(.subheadline)
                        .opacity(0.85)
                }
            }

            GlassEffectContainer(spacing: 10) {
                HStack(spacing: 10) {
                    Link(destination: CivicPartner.rockTheVote.secondaryActions[0].url) {
                        Label("Am I registered?", systemImage: "checkmark.seal.fill")
                            .font(.subheadline.weight(.semibold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                    }
                    .glassEffect(.regular.tint(CivicPartner.rockTheVote.colors[0]).interactive(), in: .capsule)

                    Link(destination: CivicPartner.pizzaToThePolls.primaryAction.url) {
                        Label("Long line? 🍕", systemImage: "takeoutbag.and.cup.and.straw.fill")
                            .font(.subheadline.weight(.semibold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                    }
                    .glassEffect(.regular.tint(CivicPartner.pizzaToThePolls.colors[0]).interactive(), in: .capsule)
                }
            }
        }
        .foregroundStyle(.white)
        .padding(18)
        .background(
            LinearGradient(
                colors: [CivicPartner.rockTheVote.colors[0], ParkTheme.moss],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            in: RoundedRectangle(cornerRadius: 26, style: .continuous)
        )
    }
}

struct TripPlanCard: View {
    let parks: [ParkDirectoryEntry]
    let savedParks: [ParkDirectoryEntry]
    let selectedParkID: String?
    let targetDate: Date
    let notes: String
    let onParkChanged: (String?) -> Void
    let onDateChanged: (Date) -> Void
    let onNotesChanged: (String) -> Void
    let onClearNotes: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(eyebrow: "Trip Plan", title: "Pick a park and keep field notes")

            if savedParks.isEmpty == false {
                ScrollView(.horizontal) {
                    HStack(spacing: 10) {
                        ForEach(savedParks) { park in
                            Button(action: { onParkChanged(park.stableID) }) {
                                HStack(spacing: 8) {
                                    Image(systemName: park.symbol)
                                    Text(park.name)
                                        .lineLimit(1)
                                }
                                .font(.subheadline.weight(.semibold))
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .background(selectedParkID == park.stableID ? ParkTheme.moss : Color.white.opacity(0.72), in: Capsule())
                                .foregroundStyle(selectedParkID == park.stableID ? .white : ParkTheme.ink)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 2)
                }
                .scrollIndicators(.hidden)
            }

            Picker("Park", selection: Binding(
                get: { selectedParkID ?? "" },
                set: { onParkChanged($0.isEmpty ? nil : $0) }
            )) {
                Text("Choose a park").tag("")
                ForEach(parks) { park in
                    Text(park.name).tag(park.stableID)
                }
            }
            .pickerStyle(.menu)
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(Color.white.opacity(0.72), in: RoundedRectangle(cornerRadius: 18, style: .continuous))

            VStack(alignment: .leading, spacing: 8) {
                Text("Target visit date")
                    .font(.headline)
                    .foregroundStyle(ParkTheme.ink)

                DatePicker(
                    "Target visit date",
                    selection: Binding(get: { targetDate }, set: onDateChanged),
                    in: Date.now...,
                    displayedComponents: .date
                )
                .labelsHidden()
                .datePickerStyle(.graphical)
                .padding(12)
                .background(Color.white.opacity(0.72), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
            }

            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text("Trip Notes")
                        .font(.headline)
                        .foregroundStyle(ParkTheme.ink)

                    Spacer()

                    if notes.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false {
                        Button("Clear") {
                            onClearNotes()
                        }
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(ParkTheme.rust)
                    }
                }

                TextEditor(text: Binding(get: { notes }, set: onNotesChanged))
                    .scrollContentBackground(.hidden)
                    .frame(minHeight: 120)
                    .padding(12)
                    .background(Color.white.opacity(0.72), in: RoundedRectangle(cornerRadius: 20, style: .continuous))

                Text("Track permits, shuttle reminders, sunrise timing, or who you’re coordinating with.")
                    .font(.footnote)
                    .foregroundStyle(ParkTheme.ink.opacity(0.68))
            }
        }
        .padding(18)
        .background(ParkCardBackground())
    }
}

struct PlannerDestinationCard: View {
    let park: ParkDirectoryEntry
    let clearSelection: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            RemoteParkImage(url: park.imageURL, colors: park.colors)
                .frame(width: 92, height: 92)
                .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))

            VStack(alignment: .leading, spacing: 6) {
                Text("Current destination")
                    .font(.caption.weight(.bold))
                    .tracking(1.5)
                    .foregroundStyle(ParkTheme.rust)

                Text(park.name)
                    .font(.title3.weight(.bold))
                    .foregroundStyle(ParkTheme.ink)

                Text(park.region)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(ParkTheme.ink.opacity(0.72))
                    .lineLimit(2)
            }

            Spacer()

            Button("Clear", action: clearSelection)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(ParkTheme.moss)
        }
        .padding(18)
        .background(ParkCardBackground())
    }
}

struct ProgressCard: View {
    let progress: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .stroke(ParkTheme.sand, lineWidth: 10)

                    Circle()
                        .trim(from: 0, to: progress)
                        .stroke(ParkTheme.moss, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                        .animation(.smooth, value: progress)

                    Text("\(Int(progress * 100))%")
                        .font(.headline.weight(.heavy))
                        .foregroundStyle(ParkTheme.ink)
                        .contentTransition(.numericText(value: progress))
                }
                .frame(width: 74, height: 74)

                VStack(alignment: .leading, spacing: 6) {
                    Text("Stewardship Progress")
                        .font(.headline)
                        .foregroundStyle(ParkTheme.ink)

                    Text(progress == 1 ? "You’re ready for a low-impact visit." : "Keep going to finish your trip prep.")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(ParkTheme.ink.opacity(0.72))
                }
            }
        }
        .padding(18)
        .background(ParkCardBackground())
    }
}

struct ChecklistRow: View {
    let item: VisitChecklistItem
    let toggle: () -> Void

    var body: some View {
        Button(action: toggle) {
            HStack(spacing: 14) {
                Image(systemName: item.isComplete ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundStyle(item.isComplete ? ParkTheme.moss : ParkTheme.ink.opacity(0.4))

                VStack(alignment: .leading, spacing: 4) {
                    Text(item.title)
                        .font(.headline)
                        .foregroundStyle(ParkTheme.ink)

                    Text(item.detail)
                        .font(.footnote)
                        .foregroundStyle(ParkTheme.ink.opacity(0.72))
                }

                Spacer()
            }
            .padding(16)
            .background(ParkCardBackground(cornerRadius: 22))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(item.title)
        .accessibilityValue(item.isComplete ? "Completed" : "Not completed")
    }
}

struct PlannerHero: View {
    let progress: Double
    let parkName: String?
    private let logoURL = CampaignContent.current.logoURL

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            AsyncImage(url: logoURL) { image in
                image
                    .resizable()
                    .scaledToFit()
            } placeholder: {
                ProgressView()
                    .tint(ParkTheme.moss)
            }
            .frame(width: 84, height: 84)

            Text("Responsible trips start before you arrive.")
                .font(.system(.title2, design: .rounded, weight: .bold))
                .foregroundStyle(ParkTheme.ink)

            Text("Use this checklist to plan a lower-impact visit, then come back before each trip to reset it.")
                .font(.subheadline)
                .foregroundStyle(ParkTheme.ink.opacity(0.75))

            HStack(spacing: 10) {
                PlannerPill(text: parkName ?? (progress == 0 ? "Start your prep" : "Keep the streak going"), systemImage: parkName == nil ? "figure.hiking" : "map.fill")
                PlannerPill(text: "Leave no trace", systemImage: "leaf.fill")
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(
                colors: [Color.white.opacity(0.84), ParkTheme.sand.opacity(0.92)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            in: RoundedRectangle(cornerRadius: 28, style: .continuous)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(Color.white.opacity(0.5), lineWidth: 1)
        }
    }
}

struct PlannerPill: View {
    let text: String
    let systemImage: String

    var body: some View {
        Label(text, systemImage: systemImage)
            .font(.caption.weight(.semibold))
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .foregroundStyle(ParkTheme.ink)
            .glassEffect(.regular, in: .capsule)
    }
}

#Preview {
    VisitPlannerView()
        .environment(SavedParksStore())
        .environment(TripPlanStore())
        .environment(EasterEggStore())
}
