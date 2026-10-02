//
//  TripPlanningStore.swift
//  Our Parks
//
//  Created by Codex on 4/6/26.
//

import Foundation

@Observable
final class SavedParksStore {
    private static let storageKey = "saved_park_ids"
    @ObservationIgnored private let userDefaults: UserDefaults
    var savedParkIDs: Set<String>

    var savedCount: Int { savedParkIDs.count }

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
        self.savedParkIDs = Set(userDefaults.stringArray(forKey: Self.storageKey) ?? [])
    }

    func isSaved(_ park: ParkDirectoryEntry) -> Bool {
        savedParkIDs.contains(park.stableID)
    }

    func toggle(_ park: ParkDirectoryEntry) {
        if isSaved(park) {
            savedParkIDs.remove(park.stableID)
        } else {
            savedParkIDs.insert(park.stableID)
        }
        persist()
    }

    func savedParks(from parks: [ParkDirectoryEntry]) -> [ParkDirectoryEntry] {
        parks.filter { savedParkIDs.contains($0.stableID) }
    }

    private func persist() {
        userDefaults.set(Array(savedParkIDs).sorted(), forKey: Self.storageKey)
    }
}

@Observable
final class TripPlanStore {
    private enum Keys {
        static let selectedParkID = "trip_plan_selected_park_id"
        static let targetDate = "trip_plan_target_date"
        static let notes = "trip_plan_notes"
    }

    @ObservationIgnored private let userDefaults: UserDefaults
    var selectedParkID: String?
    var targetDate: Date
    var notes: String

    var hasNotes: Bool {
        notes.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false
    }

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
        self.selectedParkID = userDefaults.string(forKey: Keys.selectedParkID)
        self.targetDate = userDefaults.object(forKey: Keys.targetDate) as? Date ?? .now
        self.notes = userDefaults.string(forKey: Keys.notes) ?? ""
    }

    func setPark(_ park: ParkDirectoryEntry) {
        selectedParkID = park.stableID
        persist()
    }

    func updateSelectedParkID(_ id: String?) {
        selectedParkID = id
        persist()
    }

    func updateDate(_ date: Date) {
        targetDate = date
        persist()
    }

    func updateNotes(_ notes: String) {
        self.notes = notes
        persist()
    }

    func clearNotes() {
        notes = ""
        persist()
    }

    func selectedPark(from parks: [ParkDirectoryEntry]) -> ParkDirectoryEntry? {
        parks.first { $0.stableID == selectedParkID }
    }

    private func persist() {
        userDefaults.set(selectedParkID, forKey: Keys.selectedParkID)
        userDefaults.set(targetDate, forKey: Keys.targetDate)
        userDefaults.set(notes, forKey: Keys.notes)
    }
}

extension ParkDirectoryEntry {
    var stableID: String { name }
}
