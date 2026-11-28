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
    private var consent = AdConsentGate.shared
    private var removeAds = RemoveAdsStore.shared

    var body: some View {
        // No ad request before consent allows it, and none after Remove Ads.
        if !removeAds.isAdFree {
            VStack(spacing: 8) {
                if consent.canRequestAds {
                    banner
                }
                supportRow
            }
        }
    }

    /// Remove Ads, Restore Purchase and (where Google requires it) Ad Privacy Choices.
    private var supportRow: some View {
        HStack(spacing: 16) {
            Button(removeAds.displayPrice.map { "Remove Ads – \($0)" } ?? "Remove Ads") {
                Task { await removeAds.purchase() }
            }
            .disabled(removeAds.product == nil || removeAds.isPurchasing)
            Button("Restore") {
                Task { await removeAds.restore() }
            }
            .disabled(removeAds.isPurchasing)
            AdPrivacyChoicesButton()
        }
        .font(.caption)
    }

    private var banner: some View {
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
