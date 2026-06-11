import Foundation

@MainActor
final class ProfileViewModel: ObservableObject {
    let progressStore: ProgressStore

    init(progressStore: ProgressStore) {
        self.progressStore = progressStore
    }

    var progress: UserProgress {
        progressStore.progress
    }

    var totalLessons: Int {
        MockLessonData.allLessons.count
    }

    var experienceTitle: String {
        progress.mixingExperience?.title ?? "Not set"
    }
}
