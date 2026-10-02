//
//  VisitChecklistStore.swift
//  Our Parks
//
//  Created by Codex on 4/6/26.
//

import Foundation

@Observable
final class VisitChecklistStore {
    private static let storageKey = "visit_checklist_completed_ids"
    @ObservationIgnored private let userDefaults: UserDefaults
    var items: [VisitChecklistItem]

    var progress: Double {
        guard items.isEmpty == false else { return 0 }
        let completedCount = items.filter(\.isComplete).count
        return Double(completedCount) / Double(items.count)
    }

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
        self.items = VisitChecklistStore.makeItems(using: userDefaults)
    }

    func toggle(_ id: VisitChecklistItem.ID) {
        guard let index = items.firstIndex(where: { $0.id == id }) else { return }
        items[index].isComplete.toggle()
        persist()
    }

    func reset() {
        for index in items.indices {
            items[index].isComplete = false
        }
        persist()
    }

    private func persist() {
        let completedIDs = items.filter(\.isComplete).map(\.id)
        self.userDefaults.set(completedIDs, forKey: Self.storageKey)
    }

    private static func makeItems(using userDefaults: UserDefaults) -> [VisitChecklistItem] {
        let completedIDs = Set(userDefaults.stringArray(forKey: storageKey) ?? [])

        return [
            VisitChecklistItem(id: "closures", title: "Check closures and permits", detail: "Confirm weather, trail access, fire restrictions, and reservation rules before leaving.", isComplete: completedIDs.contains("closures")),
            VisitChecklistItem(id: "waste", title: "Pack a waste plan", detail: "Bring refillables, food storage, and a trash bag so nothing gets left behind.", isComplete: completedIDs.contains("waste")),
            VisitChecklistItem(id: "wildlife", title: "Review wildlife distance rules", detail: "Know the spacing guidance for animals in the park you are visiting.", isComplete: completedIDs.contains("wildlife")),
            VisitChecklistItem(id: "routes", title: "Choose durable routes", detail: "Favor established trails and campsites over informal cut-throughs.", isComplete: completedIDs.contains("routes")),
            VisitChecklistItem(id: "community", title: "Share the park well", detail: "Plan for quiet use, safe parking, and respectful trail etiquette during busy periods.", isComplete: completedIDs.contains("community"))
        ]
    }
}

struct VisitChecklistItem: Identifiable, Equatable {
    let id: String
    let title: String
    let detail: String
    var isComplete: Bool
}
