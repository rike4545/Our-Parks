//
//  Our_ParksTests.swift
//  Our ParksTests
//
//  Created by Bryan on 4/6/26.
//

import Foundation
import Testing
@testable import Our_Parks

struct Our_ParksTests {

    @MainActor
    @Test func parkSearchMatchesNameAndCategory() async throws {
        let park = CampaignContent.current.directoryParks[0]

        #expect(park.matches(searchText: park.name))
        #expect(park.matches(searchText: park.category.rawValue))
        #expect(park.matches(searchText: "not-a-real-park") == false)
    }

    @MainActor
    @Test func checklistProgressReflectsCompletion() async throws {
        let suiteName = "OurParksTests-\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suiteName)!
        defaults.removePersistentDomain(forName: suiteName)
        let store = VisitChecklistStore(userDefaults: defaults)

        #expect(store.progress == 0)

        if let firstID = store.items.first?.id {
            store.toggle(firstID)
        }

        #expect(store.progress > 0)
    }

    @MainActor
    @Test func savedParksPersistAcrossStoreReload() async throws {
        let suiteName = "OurParksSavedTests-\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suiteName)!
        defaults.removePersistentDomain(forName: suiteName)
        let park = CampaignContent.current.directoryParks[0]

        let firstStore = SavedParksStore(userDefaults: defaults)
        firstStore.toggle(park)

        let secondStore = SavedParksStore(userDefaults: defaults)

        #expect(secondStore.isSaved(park))
    }

    @MainActor
    @Test func tripPlanPersistsSelectedParkAndNotes() async throws {
        let suiteName = "OurParksTripTests-\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suiteName)!
        defaults.removePersistentDomain(forName: suiteName)
        let park = CampaignContent.current.directoryParks[1]

        let firstStore = TripPlanStore(userDefaults: defaults)
        firstStore.setPark(park)
        firstStore.updateNotes("Check shuttle schedule before sunrise.")

        let secondStore = TripPlanStore(userDefaults: defaults)

        #expect(secondStore.selectedParkID == park.stableID)
        #expect(secondStore.notes == "Check shuttle schedule before sunrise.")
    }

}
