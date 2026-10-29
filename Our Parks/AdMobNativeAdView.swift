//
//  AdMobNativeAdView.swift
//  Our Parks
//
//  Native AdMob placement for the home feed.
//

import GoogleMobileAds
import OSLog
import SwiftUI
import UIKit

enum OurParksNativeAdConfiguration {
    #if DEBUG
    static let adUnitID = "ca-app-pub-3940256099942544/3986624511"
    #else
    static let adUnitID = "ca-app-pub-9917450718827221/9398938246"
    #endif
}

struct AdMobNativeAdSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("SPONSORED")
                .font(.caption2.weight(.semibold))
                .tracking(1.1)
                .foregroundStyle(.secondary)

            NativeAdHost()
                .frame(height: 156)
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                .accessibilityLabel("Sponsored content")
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .strokeBorder(.quaternary, lineWidth: 1)
        }
    }
}

private struct NativeAdHost: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> NativeAdHostViewController {
        NativeAdHostViewController()
    }

    func updateUIViewController(_ controller: NativeAdHostViewController, context: Context) {
        controller.loadAdIfNeeded()
    }
}

@MainActor
private final class NativeAdHostViewController: UIViewController, NativeAdLoaderDelegate, NativeAdDelegate {
    private let logger = Logger(subsystem: Bundle.main.bundleIdentifier ?? "OurParks", category: "AdMob")
    private var adLoader: AdLoader?
    private var hasStartedLoading = false
    private let nativeAdView = NativeAdView()
    private let headlineLabel = UILabel()
    private let bodyLabel = UILabel()
    private let iconImageView = UIImageView()
    private let callToActionButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .clear
        configureAdView()
    }

    func loadAdIfNeeded() {
        guard !hasStartedLoading,
              ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] != "1" else { return }
        hasStartedLoading = true
        let loader = AdLoader(
            adUnitID: OurParksNativeAdConfiguration.adUnitID,
            rootViewController: self,
            adTypes: [.native],
            options: nil
        )
        loader.delegate = self
        adLoader = loader
        loader.load(Request())
    }

    func adLoader(_ adLoader: AdLoader, didReceive nativeAd: NativeAd) {
        nativeAd.delegate = self
        nativeAdView.nativeAd = nativeAd
        headlineLabel.text = nativeAd.headline
        bodyLabel.text = nativeAd.body
        bodyLabel.isHidden = nativeAd.body == nil
        iconImageView.image = nativeAd.icon?.image
        iconImageView.isHidden = nativeAd.icon == nil

        if let title = nativeAd.callToAction {
            callToActionButton.setTitle(title, for: .normal)
            callToActionButton.isHidden = false
        } else {
            callToActionButton.isHidden = true
        }
    }

    func adLoader(_ adLoader: AdLoader, didFailToReceiveAdWithError error: Error) {
        logger.error("Native ad failed to load: \(error.localizedDescription, privacy: .public)")
        nativeAdView.isHidden = true
    }

    private func configureAdView() {
        nativeAdView.translatesAutoresizingMaskIntoConstraints = false
        nativeAdView.backgroundColor = .clear
        view.addSubview(nativeAdView)

        let textStack = UIStackView(arrangedSubviews: [headlineLabel, bodyLabel, callToActionButton])
        textStack.axis = .vertical
        textStack.alignment = .leading
        textStack.spacing = 5
        textStack.translatesAutoresizingMaskIntoConstraints = false

        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        iconImageView.contentMode = .scaleAspectFit
        iconImageView.clipsToBounds = true
        iconImageView.layer.cornerRadius = 10

        headlineLabel.font = .preferredFont(forTextStyle: .headline)
        headlineLabel.adjustsFontForContentSizeCategory = true
        headlineLabel.numberOfLines = 2
        headlineLabel.textColor = .label

        bodyLabel.font = .preferredFont(forTextStyle: .subheadline)
        bodyLabel.adjustsFontForContentSizeCategory = true
        bodyLabel.numberOfLines = 2
        bodyLabel.textColor = .secondaryLabel

        callToActionButton.titleLabel?.font = .preferredFont(forTextStyle: .subheadline)
        callToActionButton.contentHorizontalAlignment = .leading
        callToActionButton.isUserInteractionEnabled = false
        callToActionButton.setTitleColor(.tintColor, for: .normal)

        nativeAdView.addSubview(iconImageView)
        nativeAdView.addSubview(textStack)

        nativeAdView.headlineView = headlineLabel
        nativeAdView.bodyView = bodyLabel
        nativeAdView.iconView = iconImageView
        nativeAdView.callToActionView = callToActionButton

        NSLayoutConstraint.activate([
            nativeAdView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            nativeAdView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            nativeAdView.topAnchor.constraint(equalTo: view.topAnchor),
            nativeAdView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            iconImageView.leadingAnchor.constraint(equalTo: nativeAdView.leadingAnchor, constant: 4),
            iconImageView.topAnchor.constraint(equalTo: nativeAdView.topAnchor, constant: 4),
            iconImageView.widthAnchor.constraint(equalToConstant: 60),
            iconImageView.heightAnchor.constraint(equalToConstant: 60),
            textStack.leadingAnchor.constraint(equalTo: iconImageView.trailingAnchor, constant: 12),
            textStack.trailingAnchor.constraint(equalTo: nativeAdView.trailingAnchor, constant: -4),
            textStack.topAnchor.constraint(equalTo: nativeAdView.topAnchor, constant: 4),
            textStack.bottomAnchor.constraint(lessThanOrEqualTo: nativeAdView.bottomAnchor, constant: -4)
        ])
    }
}
