import SwiftUI

struct RootView: View {
    @ObservedObject var appViewModel: AppViewModel

    var body: some View {
        Group {
            if appViewModel.shouldShowOnboarding {
                OnboardingView(progressStore: appViewModel.progressStore)
            } else {
                MainTabView(
                    progressStore: appViewModel.progressStore,
                    audioService: appViewModel.audioService
                )
            }
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    RootView(appViewModel: AppViewModel())
}
