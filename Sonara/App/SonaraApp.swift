import SwiftUI

@main
struct SonaraApp: App {
    @StateObject private var appViewModel = AppViewModel()

    var body: some Scene {
        WindowGroup {
            RootView(appViewModel: appViewModel)
        }
    }
}
