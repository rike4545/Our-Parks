//
//  AdMobBannerView.swift
//  Our Parks
//
//  Created by Codex on 4/6/26.
//

import GoogleMobileAds
import OSLog
import SwiftUI
import UIKit

enum AdMobConfiguration {
    static let appID = "ca-app-pub-9917450718827221~2359450549"

    #if DEBUG
    static let bannerAdUnitID = "ca-app-pub-3940256099942544/2435281174"
    #else
    static let bannerAdUnitID = "ca-app-pub-9917450718827221/5616169271"
    #endif
}

struct AdMobBannerSection: View {
    var body: some View {
        GeometryReader { proxy in
            let width = max(proxy.size.width, 320)
            let adSize = largeAnchoredAdaptiveBanner(width: width)

            AdaptiveBannerView(adSize: adSize)
                .frame(width: adSize.size.width, height: adSize.size.height)
                .frame(maxWidth: .infinity)
        }
        .frame(height: 100)
    }
}

private struct AdaptiveBannerView: UIViewControllerRepresentable {
    let adSize: AdSize

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIViewController(context: Context) -> BannerHostViewController {
        let viewController = BannerHostViewController()
        viewController.bannerView.adUnitID = AdMobConfiguration.bannerAdUnitID
        viewController.bannerView.rootViewController = viewController
        viewController.bannerView.delegate = context.coordinator
        return viewController
    }

    func updateUIViewController(_ viewController: BannerHostViewController, context: Context) {
        guard ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] != "1" else { return }
        guard viewController.appliedAdSize != adSize.size else { return }

        viewController.appliedAdSize = adSize.size
        viewController.bannerView.adSize = adSize
        viewController.bannerView.load(Request())
    }

    final class Coordinator: NSObject, BannerViewDelegate {
        func bannerViewDidReceiveAd(_ bannerView: BannerView) {}

        private let logger = Logger(subsystem: Bundle.main.bundleIdentifier ?? "OurParks", category: "AdMob")

        func bannerView(_ bannerView: BannerView, didFailToReceiveAdWithError error: any Error) {
            logger.error("Banner failed to load: \(error.localizedDescription, privacy: .public)")
        }
    }
}

private final class BannerHostViewController: UIViewController {
    let bannerView = BannerView()
    var appliedAdSize: CGSize = .zero

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .clear

        bannerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bannerView)

        NSLayoutConstraint.activate([
            bannerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            bannerView.topAnchor.constraint(equalTo: view.topAnchor),
            bannerView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}
