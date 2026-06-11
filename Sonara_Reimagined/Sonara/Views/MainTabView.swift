import SwiftUI

struct MainTabView: View {
    let progressStore: ProgressStore
    let audioService: AudioService

    var body: some View {
        TabView {
            HomeView(progressStore: progressStore, audioService: audioService)
                .tabItem {
                    Label("Learn", systemImage: "headphones")
                }

            ProfileView(progressStore: progressStore)
                .tabItem {
                    Label("Profile", systemImage: "person.crop.circle")
                }
        }
        .tint(SonaraTheme.accent)
    }
}

#Preview {
    MainTabView(progressStore: ProgressStore(), audioService: AudioService())
}
