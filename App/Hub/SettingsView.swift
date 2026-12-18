import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(StoreManager.self) private var store
    @Environment(AdsManager.self) private var ads
    @Environment(ProgressStore.self) private var progress

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    if store.adsRemoved {
                        Label("Ads removed. Thank you!", systemImage: "checkmark.seal.fill")
                            .foregroundStyle(.green)
                    } else {
                        Button {
                            Task { await store.purchase() }
                        } label: {
                            HStack {
                                Label("Remove Ads", systemImage: "nosign")
                                Spacer()
                                Text(store.product?.displayPrice ?? "")
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .disabled(store.isBusy)
                    }
                    Button("Restore Purchases") { Task { await store.restore() } }
                        .disabled(store.isBusy)
                } footer: {
                    Text("Removes between-puzzle ads. You can still watch optional videos for free hints.")
                }

                Section("Hints") {
                    LabeledContent("Hints left", value: "\(progress.hints)")
                    Button("Watch a video for \(AdConfig.hintsPerRewardedAd) hints") {
                        Task {
                            if await ads.showRewarded() { progress.addHints(AdConfig.hintsPerRewardedAd) }
                        }
                    }
                }

                if ads.privacyOptionsRequired {
                    Section {
                        Button("Privacy choices") { Task { await ads.presentPrivacyOptions() } }
                    }
                }

                Section("About") {
                    LabeledContent("Version", value: Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")
                    Text("All puzzles are generated on your device and work offline.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Settings")
            .toolbar { Button("Done") { dismiss() } }
            .alert("Purchase problem", isPresented: Binding(
                get: { store.errorMessage != nil },
                set: { if !$0 { store.errorMessage = nil } })) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(store.errorMessage ?? "")
            }
        }
    }
}
