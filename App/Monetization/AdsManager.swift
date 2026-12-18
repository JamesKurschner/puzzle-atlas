import SwiftUI
import AppTrackingTransparency
#if canImport(GoogleMobileAds)
import GoogleMobileAds
#endif
#if canImport(UserMessagingPlatform)
import UserMessagingPlatform
#endif

/// Loads and shows AdMob rewarded and interstitial ads.
///
/// If the Google Mobile Ads package isn't added yet, the app still builds and
/// a simulated rewarded ad grants hints, so the whole flow can be tested.
@Observable
@MainActor
final class AdsManager {
    var adsRemoved = false
    private(set) var started = false
    @ObservationIgnored private var finishedSinceInterstitial = 0
    @ObservationIgnored private var lastInterstitial = Date.distantPast

    #if canImport(GoogleMobileAds)
    @ObservationIgnored private var rewarded: RewardedAd?
    @ObservationIgnored private var interstitial: InterstitialAd?
    private let delegate = FullScreenDelegate()
    #endif

    var privacyOptionsRequired: Bool {
        #if canImport(UserMessagingPlatform)
        ConsentInformation.shared.privacyOptionsRequirementStatus == .required
        #else
        false
        #endif
    }

    func start() async {
        guard !started else { return }
        started = true
        await gatherConsent()
        await requestTrackingIfNeeded()
        #if canImport(GoogleMobileAds)
        guard canRequestAds else { return }
        MobileAds.shared.start(completionHandler: nil)
        await loadRewarded()
        await loadInterstitial()
        #endif
    }

    private var canRequestAds: Bool {
        #if canImport(UserMessagingPlatform)
        ConsentInformation.shared.canRequestAds
        #else
        true
        #endif
    }

    // MARK: Consent (GDPR / US state privacy via Google's UMP)

    private func gatherConsent() async {
        #if canImport(UserMessagingPlatform)
        await withCheckedContinuation { (cont: CheckedContinuation<Void, Never>) in
            ConsentInformation.shared.requestConsentInfoUpdate(with: RequestParameters()) { _ in
                cont.resume()
            }
        }
        try? await ConsentForm.loadAndPresentIfRequired(from: nil)
        #endif
    }

    func presentPrivacyOptions() async {
        #if canImport(UserMessagingPlatform)
        try? await ConsentForm.presentPrivacyOptionsForm(from: nil)
        #endif
    }

    private func requestTrackingIfNeeded() async {
        guard ATTrackingManager.trackingAuthorizationStatus == .notDetermined else { return }
        // Apple requires the app to be active when asking.
        try? await Task.sleep(for: .seconds(1))
        _ = await ATTrackingManager.requestTrackingAuthorization()
    }

    // MARK: Rewarded

    /// Shows a rewarded ad. Returns true if the player earned the reward.
    /// Rewarded ads are always offered, even after "Remove Ads" (players choose to watch them).
    func showRewarded() async -> Bool {
        #if canImport(GoogleMobileAds)
        if rewarded == nil { await loadRewarded() }
        guard let ad = rewarded else { return false }
        rewarded = nil
        var earned = false
        await withCheckedContinuation { (cont: CheckedContinuation<Void, Never>) in
            delegate.onDismiss = { cont.resume() }
            ad.fullScreenContentDelegate = delegate
            ad.present(from: nil) { earned = true }
        }
        Task { await loadRewarded() }
        return earned
        #else
        // Simulated ad for development builds without the SDK.
        try? await Task.sleep(for: .seconds(1))
        return true
        #endif
    }

    // MARK: Interstitial

    /// Call when the player leaves a finished puzzle (a natural break).
    func puzzleFinished() async {
        guard !adsRemoved else { return }
        finishedSinceInterstitial += 1
        guard finishedSinceInterstitial >= AdConfig.interstitialEvery,
              Date().timeIntervalSince(lastInterstitial) >= AdConfig.interstitialMinGap else { return }
        #if canImport(GoogleMobileAds)
        guard let ad = interstitial else { await loadInterstitial(); return }
        interstitial = nil
        finishedSinceInterstitial = 0
        lastInterstitial = Date()
        await withCheckedContinuation { (cont: CheckedContinuation<Void, Never>) in
            delegate.onDismiss = { cont.resume() }
            ad.fullScreenContentDelegate = delegate
            ad.present(from: nil)
        }
        await loadInterstitial()
        #endif
    }

    #if canImport(GoogleMobileAds)
    private func loadRewarded() async {
        guard canRequestAds else { return }
        rewarded = try? await RewardedAd.load(with: AdConfig.rewardedUnitID, request: Request())
    }

    private func loadInterstitial() async {
        guard canRequestAds, !adsRemoved else { return }
        interstitial = try? await InterstitialAd.load(with: AdConfig.interstitialUnitID, request: Request())
    }
    #endif
}

#if canImport(GoogleMobileAds)
private final class FullScreenDelegate: NSObject, FullScreenContentDelegate {
    var onDismiss: (() -> Void)?

    private func finish() {
        let done = onDismiss
        onDismiss = nil
        done?()
    }

    func adDidDismissFullScreenContent(_ ad: FullScreenPresentingAd) { finish() }
    func ad(_ ad: FullScreenPresentingAd, didFailToPresentFullScreenContentWithError error: Error) { finish() }
}
#endif
