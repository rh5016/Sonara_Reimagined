import SwiftUI

struct LessonView: View {
    @StateObject private var viewModel: LessonViewModel
    @Environment(\.dismiss) private var dismiss

    init(lesson: Lesson, progressStore: ProgressStore, audioService: AudioService) {
        _viewModel = StateObject(wrappedValue: LessonViewModel(
            lesson: lesson,
            progressStore: progressStore,
            audioService: audioService
        ))
    }

    var body: some View {
        ZStack {
            SonaraTheme.background.ignoresSafeArea()

            VStack(spacing: 0) {
                lessonHeader

                switch viewModel.phase {
                case .exercise:
                    ExerciseView(viewModel: viewModel)
                case .feedback(let isCorrect):
                    FeedbackView(
                        isCorrect: isCorrect,
                        explanation: viewModel.currentExercise.explanation,
                        xpEarned: isCorrect ? viewModel.currentExercise.xpReward : 0,
                        onContinue: viewModel.continueFromFeedback,
                        onRetry: viewModel.retry
                    )
                case .completed:
                    LessonCompleteView(
                        lesson: viewModel.lesson,
                        earnedXP: viewModel.earnedXPThisSession,
                        onDone: { dismiss() }
                    )
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    viewModel.cleanup()
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(SonaraTheme.textSecondary)
                        .padding(8)
                        .background(SonaraTheme.surface)
                        .clipShape(Circle())
                }
            }
        }
        .onDisappear {
            viewModel.cleanup()
        }
    }

    private var lessonHeader: some View {
        VStack(alignment: .leading, spacing: SonaraTheme.spacingSM) {
            Text(viewModel.lesson.title)
                .font(SonaraTheme.caption())
                .foregroundStyle(SonaraTheme.textTertiary)

            ProgressBar(progress: viewModel.exerciseProgress)

            Text("Exercise \(viewModel.currentExerciseIndex + 1) of \(viewModel.lesson.exercises.count)")
                .font(SonaraTheme.caption2())
                .foregroundStyle(SonaraTheme.textTertiary)
        }
        .padding(.horizontal, SonaraTheme.spacingLG)
        .padding(.top, SonaraTheme.spacingMD)
        .padding(.bottom, SonaraTheme.spacingLG)
    }
}

#Preview {
    NavigationStack {
        LessonView(
            lesson: MockLessonData.allLessons[0],
            progressStore: ProgressStore(),
            audioService: AudioService()
        )
    }
}
