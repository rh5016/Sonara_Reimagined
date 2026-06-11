import Foundation

@MainActor
final class AppViewModel: ObservableObject {
    let progressStore: ProgressStore
    let audioService: AudioService

    init(progressStore: ProgressStore = ProgressStore(), audioService: AudioService = AudioService()) {
        self.progressStore = progressStore
        self.audioService = audioService
    }

    var shouldShowOnboarding: Bool {
        !progressStore.progress.hasCompletedOnboarding
    }
}
