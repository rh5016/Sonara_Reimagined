import SwiftUI

struct ExerciseView: View {
    @ObservedObject var viewModel: LessonViewModel

    var body: some View {
        VStack(spacing: SonaraTheme.spacingXL) {
            Spacer(minLength: SonaraTheme.spacingMD)

            Text(viewModel.currentExercise.question)
                .font(SonaraTheme.title2())
                .foregroundStyle(SonaraTheme.textPrimary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, SonaraTheme.spacingLG)

            audioSection

            answerSection

            Spacer()

            SonaraButton(
                title: "Check Answer",
                isEnabled: viewModel.canSubmit
            ) {
                viewModel.submitAnswer()
            }
            .padding(.horizontal, SonaraTheme.spacingLG)
            .padding(.bottom, SonaraTheme.spacingXL)
        }
    }

    @ViewBuilder
    private var audioSection: some View {
        if viewModel.currentExercise.isABComparison {
            HStack(spacing: SonaraTheme.spacingLG) {
                AudioPlayButton(
                    label: "Version A",
                    isActive: viewModel.audioService.currentVersion == .a
                ) {
                    viewModel.playVersionA()
                }

                AudioPlayButton(
                    label: "Version B",
                    isActive: viewModel.audioService.currentVersion == .b
                ) {
                    viewModel.playVersionB()
                }
            }
            .padding(.horizontal, SonaraTheme.spacingXL)
        } else {
            VStack(spacing: SonaraTheme.spacingMD) {
                AudioPlayButton(
                    label: viewModel.audioService.isPlaying ? "Playing..." : "Play Example",
                    isActive: viewModel.audioService.isPlaying
                ) {
                    if viewModel.audioService.isPlaying {
                        viewModel.stopAudio()
                    } else {
                        viewModel.playSingle()
                    }
                }
                .frame(width: 160)

                Text("Listen carefully, then choose the boosted range")
                    .font(SonaraTheme.caption())
                    .foregroundStyle(SonaraTheme.textTertiary)
            }
        }
    }

    @ViewBuilder
    private var answerSection: some View {
        if viewModel.currentExercise.isABComparison {
            VStack(spacing: SonaraTheme.spacingSM) {
                ForEach(ABChoice.allCases) { choice in
                    SelectionCard(
                        title: choice.label,
                        isSelected: viewModel.selectedABChoice == choice
                    ) {
                        viewModel.selectAB(choice)
                    }
                }
            }
            .padding(.horizontal, SonaraTheme.spacingLG)
        } else {
            VStack(spacing: SonaraTheme.spacingSM) {
                ForEach(FrequencyRange.allCases) { range in
                    SelectionCard(
                        title: range.title,
                        detail: range.frequencyDescription,
                        isSelected: viewModel.selectedFrequencyRange == range
                    ) {
                        viewModel.selectFrequency(range)
                    }
                }
            }
            .padding(.horizontal, SonaraTheme.spacingLG)
        }
    }
}
