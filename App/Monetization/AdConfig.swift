import Foundation

/// Ad settings. These are Google's public TEST ids, safe to use while developing.
/// Before release, replace them with the ids from your AdMob account
/// (and update GADApplicationIdentifier in project.yml).
enum AdConfig {
    static let rewardedUnitID = "ca-app-pub-3940256099942544/1712485313"
    static let interstitialUnitID = "ca-app-pub-3940256099942544/4411468910"

    /// Show an interstitial after every Nth finished puzzle...
    static let interstitialEvery = 3
    /// ...but never more often than this many seconds apart.
    static let interstitialMinGap: TimeInterval = 120
    /// Hints granted for watching one rewarded ad.
    static let hintsPerRewardedAd = 3
}
