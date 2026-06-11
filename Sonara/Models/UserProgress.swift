import Foundation

struct UserProgress: Codable, Equatable {
    var hasCompletedOnboarding: Bool
    var mixingExperience: MixingExperience?
    var totalXP: Int
    var completedLessonIDs: Set<String>
    var totalCorrectAnswers: Int
    var totalAnswerAttempts: Int
    var currentStreak: Int
    var longestStreak: Int
    var lastPracticeDate: Date?

    static let initial = UserProgress(
        hasCompletedOnboarding: false,
        mixingExperience: nil,
        totalXP: 0,
        completedLessonIDs: [],
        totalCorrectAnswers: 0,
        totalAnswerAttempts: 0,
        currentStreak: 0,
        longestStreak: 0,
        lastPracticeDate: nil
    )

    var playerLevel: Int {
        max(1, totalXP / 100 + 1)
    }

    var xpProgressInCurrentLevel: Double {
        let xpIntoLevel = totalXP % 100
        return Double(xpIntoLevel) / 100.0
    }

    var xpUntilNextLevel: Int {
        100 - (totalXP % 100)
    }

    var accuracyPercentage: Double {
        guard totalAnswerAttempts > 0 else { return 0 }
        return Double(totalCorrectAnswers) / Double(totalAnswerAttempts) * 100
    }

    var lessonsCompleted: Int {
        completedLessonIDs.count
    }

    mutating func recordCorrectAnswer(xp: Int) {
        totalCorrectAnswers += 1
        totalAnswerAttempts += 1
        totalXP += xp
        updateStreak()
    }

    mutating func recordIncorrectAnswer() {
        totalAnswerAttempts += 1
        updateStreak()
    }

    mutating func completeLesson(_ lessonID: String, bonusXP: Int) {
        guard !completedLessonIDs.contains(lessonID) else { return }
        completedLessonIDs.insert(lessonID)
        totalXP += bonusXP
        updateStreak()
    }

    private mutating func updateStreak() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        if let lastDate = lastPracticeDate {
            let lastDay = calendar.startOfDay(for: lastDate)
            let dayDifference = calendar.dateComponents([.day], from: lastDay, to: today).day ?? 0

            switch dayDifference {
            case 0:
                break
            case 1:
                currentStreak += 1
            default:
                currentStreak = 1
            }
        } else {
            currentStreak = 1
        }

        longestStreak = max(longestStreak, currentStreak)
        lastPracticeDate = Date()
    }
}
