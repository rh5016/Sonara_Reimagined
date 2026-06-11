import Foundation

@MainActor
final class ProgressStore: ObservableObject {
    @Published private(set) var progress: UserProgress

    private let storageKey = "sonara.user.progress"
    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        if let data = defaults.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode(UserProgress.self, from: data) {
            self.progress = decoded
        } else {
            self.progress = .initial
        }
    }

    func completeOnboarding(experience: MixingExperience) {
        progress.hasCompletedOnboarding = true
        progress.mixingExperience = experience
        save()
    }

    func recordCorrectAnswer(xp: Int) {
        progress.recordCorrectAnswer(xp: xp)
        save()
    }

    func recordIncorrectAnswer() {
        progress.recordIncorrectAnswer()
        save()
    }

    func completeLesson(_ lessonID: String, bonusXP: Int) {
        progress.completeLesson(lessonID, bonusXP: bonusXP)
        save()
    }

    func isLessonCompleted(_ lessonID: String) -> Bool {
        progress.completedLessonIDs.contains(lessonID)
    }

    func resetProgress() {
        progress = .initial
        save()
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(progress) else { return }
        defaults.set(data, forKey: storageKey)
    }
}
