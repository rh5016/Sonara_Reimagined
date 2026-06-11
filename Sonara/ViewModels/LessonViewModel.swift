import Foundation

enum LessonPhase: Equatable {
    case exercise
    case feedback(isCorrect: Bool)
    case completed
}

@MainActor
final class LessonViewModel: ObservableObject {
    let lesson: Lesson
    let progressStore: ProgressStore
    let audioService: AudioService

    @Published private(set) var currentExerciseIndex = 0
    @Published private(set) var phase: LessonPhase = .exercise
    @Published private(set) var selectedABChoice: ABChoice?
    @Published private(set) var selectedFrequencyRange: FrequencyRange?
    @Published private(set) var earnedXPThisSession = 0
    @Published private(set) var hasAnswered = false

    init(lesson: Lesson, progressStore: ProgressStore, audioService: AudioService) {
        self.lesson = lesson
        self.progressStore = progressStore
        self.audioService = audioService
    }

    var currentExercise: Exercise {
        lesson.exercises[currentExerciseIndex]
    }

    var exerciseProgress: Double {
        guard !lesson.exercises.isEmpty else { return 0 }
        return Double(currentExerciseIndex) / Double(lesson.exercises.count)
    }

    var isLastExercise: Bool {
        currentExerciseIndex >= lesson.exercises.count - 1
    }

    // MARK: - Selection

    func selectAB(_ choice: ABChoice) {
        selectedABChoice = choice
    }

    func selectFrequency(_ range: FrequencyRange) {
        selectedFrequencyRange = range
    }

    func playVersionA() {
        audioService.play(example: currentExercise.audioExample, version: .a)
    }

    func playVersionB() {
        audioService.play(example: currentExercise.audioExample, version: .b)
    }

    func playSingle() {
        audioService.play(example: currentExercise.audioExample, version: .single)
    }

    func stopAudio() {
        audioService.stop()
    }

    // MARK: - Submission

    var canSubmit: Bool {
        let exercise = currentExercise
        if exercise.isABComparison {
            return selectedABChoice != nil
        }
        return selectedFrequencyRange != nil
    }

    func submitAnswer() {
        guard canSubmit, !hasAnswered else { return }

        let isCorrect = evaluateAnswer()
        hasAnswered = true
        audioService.stop()

        if isCorrect {
            progressStore.recordCorrectAnswer(xp: currentExercise.xpReward)
            earnedXPThisSession += currentExercise.xpReward
            phase = .feedback(isCorrect: true)
        } else {
            progressStore.recordIncorrectAnswer()
            phase = .feedback(isCorrect: false)
        }
    }

    func retry() {
        selectedABChoice = nil
        selectedFrequencyRange = nil
        hasAnswered = false
        phase = .exercise
    }

    func continueFromFeedback() {
        if isLastExercise {
            progressStore.completeLesson(lesson.id, bonusXP: lesson.completionXPReward)
            earnedXPThisSession += lesson.completionXPReward
            phase = .completed
            audioService.stop()
        } else {
            currentExerciseIndex += 1
            resetForNextExercise()
        }
    }

    func cleanup() {
        audioService.stop()
    }

    // MARK: - Private

    private func evaluateAnswer() -> Bool {
        let exercise = currentExercise
        if exercise.isABComparison {
            return selectedABChoice == exercise.correctABChoice
        }
        return selectedFrequencyRange == exercise.correctFrequencyRange
    }

    private func resetForNextExercise() {
        selectedABChoice = nil
        selectedFrequencyRange = nil
        hasAnswered = false
        phase = .exercise
    }
}
