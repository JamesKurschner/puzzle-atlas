import SwiftUI
import StoreKit

/// One non-consumable in-app purchase: "Remove Ads". Uses StoreKit 2 (no server needed).
@Observable
@MainActor
final class StoreManager {
    /// Must match the product id you create in App Store Connect.
    static let removeAdsID = "com.puzzleatlas.app.removeads"

    private(set) var product: Product?
    private(set) var adsRemoved: Bool = UserDefaults.standard.bool(forKey: "adsRemoved")
    private(set) var isBusy = false
    var errorMessage: String?
    private var updates: Task<Void, Never>?

    func start() async {
        updates?.cancel()
        updates = Task { [weak self] in
            for await result in StoreKit.Transaction.updates {
                await self?.handle(result)
            }
        }
        await refreshEntitlements()
        product = try? await Product.products(for: [Self.removeAdsID]).first
    }

    func purchase() async {
        guard let product else {
            errorMessage = "The store isn't available right now. Try again later."
            return
        }
        isBusy = true
        defer { isBusy = false }
        do {
            switch try await product.purchase() {
            case .success(let verification):
                await handle(verification)
            case .pending, .userCancelled:
                break
            @unknown default:
                break
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func restore() async {
        isBusy = true
        defer { isBusy = false }
        try? await AppStore.sync()
        await refreshEntitlements()
    }

    private func handle(_ result: VerificationResult<StoreKit.Transaction>) async {
        guard case .verified(let transaction) = result else { return }
        if transaction.productID == Self.removeAdsID {
            setAdsRemoved(transaction.revocationDate == nil)
        }
        await transaction.finish()
    }

    private func refreshEntitlements() async {
        var owned = false
        for await result in StoreKit.Transaction.currentEntitlements {
            if case .verified(let t) = result, t.productID == Self.removeAdsID, t.revocationDate == nil {
                owned = true
            }
        }
        setAdsRemoved(owned)
    }

    private func setAdsRemoved(_ value: Bool) {
        adsRemoved = value
        UserDefaults.standard.set(value, forKey: "adsRemoved")
    }
}
