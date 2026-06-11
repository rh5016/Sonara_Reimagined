import Foundation

enum OnboardingStep: Int, CaseIterable {
    case experience
    case welcome
}

@MainActor
final class OnboardingViewModel: ObservableObject {
    @Published var currentStep: OnboardingStep = .experience
    @Published var selectedExperience: MixingExperience?

    private let progressStore: ProgressStore

    init(progressStore: ProgressStore) {
        self.progressStore = progressStore
    }

    var canContinue: Bool {
        switch currentStep {
        case .experience:
            return selectedExperience != nil
        case .welcome:
            return true
        }
    }

    func advance() {
        switch currentStep {
        case .experience:
            currentStep = .welcome
        case .welcome:
            guard let experience = selectedExperience else { return }
            progressStore.completeOnboarding(experience: experience)
        }
    }

    func goBack() {
        switch currentStep {
        case .experience:
            break
        case .welcome:
            currentStep = .experience
        }
    }
}
