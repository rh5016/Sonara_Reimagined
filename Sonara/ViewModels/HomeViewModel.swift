import Foundation

@MainActor
final class HomeViewModel: ObservableObject {
    let progressStore: ProgressStore

    let levels: [LessonLevel]

    init(progressStore: ProgressStore, levels: [LessonLevel] = MockLessonData.allLevels) {
        self.progressStore = progressStore
        self.levels = levels
    }

    var progress: UserProgress {
        progressStore.progress
    }

    var continueLesson: Lesson? {
        MockLessonData.nextIncompleteLesson(after: progress.completedLessonIDs)
    }

    func isLessonCompleted(_ lesson: Lesson) -> Bool {
        progressStore.isLessonCompleted(lesson.id)
    }

    func isLessonLocked(_ lesson: Lesson) -> Bool {
        guard let index = MockLessonData.allLessons.firstIndex(where: { $0.id == lesson.id }) else {
            return true
        }
        if index == 0 { return false }

        let previousLesson = MockLessonData.allLessons[index - 1]
        return !progressStore.isLessonCompleted(previousLesson.id)
    }

    func completedCount(in level: LessonLevel) -> Int {
        level.lessons.filter { progressStore.isLessonCompleted($0.id) }.count
    }
}
