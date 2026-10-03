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


    @MainActor
    @Test func electionDayFollowsFirstMondayInNovember() async throws {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "UTC")!
        func day(_ year: Int, _ month: Int, _ day: Int) -> Date {
            calendar.date(from: DateComponents(year: year, month: month, day: day))!
        }

        #expect(ElectionDay.isElectionDay(day(2026, 11, 3), calendar: calendar))
        #expect(ElectionDay.isElectionDay(day(2028, 11, 7), calendar: calendar))
        // Nov 1, 2022 was a Tuesday but came before the first Monday.
        #expect(ElectionDay.isElectionDay(day(2022, 11, 1), calendar: calendar) == false)
        #expect(ElectionDay.isElectionDay(day(2022, 11, 8), calendar: calendar))
        #expect(ElectionDay.isElectionDay(day(2026, 10, 6), calendar: calendar) == false)

        #expect(ElectionDay.next(onOrAfter: day(2026, 10, 2), calendar: calendar) == day(2026, 11, 3))
        #expect(ElectionDay.next(onOrAfter: day(2026, 11, 4), calendar: calendar) == day(2027, 11, 2))
    }

    @MainActor
    @Test func secretSearchesUnlockCivicPartners() async throws {
        #expect(EasterEgg.partner(forSearch: "Pizza")?.id == CivicPartner.pizzaToThePolls.id)
        #expect(EasterEgg.partner(forSearch: "  rock the vote ")?.id == CivicPartner.rockTheVote.id)
        #expect(EasterEgg.partner(forSearch: "register")?.id == CivicPartner.rockTheVote.id)
        #expect(EasterEgg.partner(forSearch: "Volunteer")?.id == CivicPartner.volunteerBlue.id)
        #expect(EasterEgg.partner(forSearch: "phone bank")?.id == CivicPartner.volunteerBlue.id)
        #expect(EasterEgg.partner(forSearch: "donate")?.id == CivicPartner.actBlue.id)
        #expect(EasterEgg.partner(forSearch: "ActBlue")?.id == CivicPartner.actBlue.id)
        #expect(EasterEgg.partner(forSearch: "Zion") == nil)
        #expect(EasterEgg.partner(forSearch: "") == nil)
    }

    @MainActor
    @Test func easterEggDiscoveriesPersistOnce() async throws {
        let suiteName = "OurParksEggTests-\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suiteName)!
        defaults.removePersistentDomain(forName: suiteName)

        let firstStore = EasterEggStore(userDefaults: defaults)
        #expect(firstStore.discover(.pizzaSearch))
        #expect(firstStore.discover(.pizzaSearch) == false)

        let secondStore = EasterEggStore(userDefaults: defaults)
        #expect(secondStore.hasFound(.pizzaSearch))
        #expect(secondStore.foundCount == 1)
    }

}
