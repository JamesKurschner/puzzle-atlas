import SwiftUI

@main
struct PuzzleAtlasApp: App {
    @State private var progress = ProgressStore()
    @State private var store = StoreManager()
    @State private var ads = AdsManager()

    var body: some Scene {
        WindowGroup {
            HubView()
                .environment(progress)
                .environment(store)
                .environment(ads)
                .task {
                    await store.start()
                    ads.adsRemoved = store.adsRemoved
                    await ads.start()
                }
                .onChange(of: store.adsRemoved) { _, removed in
                    ads.adsRemoved = removed
                }
        }
    }
}
