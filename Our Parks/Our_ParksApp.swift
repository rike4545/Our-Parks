//
//  Our_ParksApp.swift
//  Our Parks
//
//  Created by Bryan on 4/6/26.
//

import GoogleMobileAds
import SwiftUI

final class AppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil
    ) -> Bool {
        let appID = Bundle.main.object(forInfoDictionaryKey: "GADApplicationIdentifier") as? String

        if let appID, !appID.isEmpty {
            MobileAds.shared.start()
        } else {
            assertionFailure("Missing GADApplicationIdentifier in Info.plist")
        }

        return true
    }
}

@main
struct Our_ParksApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @State private var savedParks = SavedParksStore()
    @State private var tripPlan = TripPlanStore()
    @State private var easterEggs = EasterEggStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(savedParks)
                .environment(tripPlan)
                .environment(easterEggs)
        }
    }
}
