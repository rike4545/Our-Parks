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
                // Park photos are large and rarely change; give AsyncImage a roomier cache
                // than the system default so tab switches don't re-download them.
                .asyncImageURLSession(ParkImageSession.shared)
        }
    }
}

enum ParkImageSession {
    static let shared: URLSession = {
        let configuration = URLSessionConfiguration.default
        configuration.urlCache = URLCache(
            memoryCapacity: 48 * 1024 * 1024,
            diskCapacity: 256 * 1024 * 1024
        )
        configuration.requestCachePolicy = .returnCacheDataElseLoad
        return URLSession(configuration: configuration)
    }()
}
