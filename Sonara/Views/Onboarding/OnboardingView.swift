import SwiftUI

struct OnboardingView: View {
    @StateObject private var viewModel: OnboardingViewModel

    init(progressStore: ProgressStore) {
        _viewModel = StateObject(wrappedValue: OnboardingViewModel(progressStore: progressStore))
    }

    var body: some View {
        ZStack {
            SonaraTheme.background.ignoresSafeArea()

            VStack(spacing: 0) {
                progressIndicator
                    .padding(.top, SonaraTheme.spacingLG)
                    .padding(.horizontal, SonaraTheme.spacingLG)

                Spacer(minLength: SonaraTheme.spacingXL)

                Group {
                    switch viewModel.currentStep {
                    case .experience:
                        experienceStep
                    case .welcome:
                        welcomeStep
                    }
                }
                .padding(.horizontal, SonaraTheme.spacingLG)
                .transition(.asymmetric(
                    insertion: .move(edge: .trailing).combined(with: .opacity),
                    removal: .move(edge: .leading).combined(with: .opacity)
                ))

                Spacer()

                footer
                    .padding(.horizontal, SonaraTheme.spacingLG)
                    .padding(.bottom, SonaraTheme.spacingXL)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: viewModel.currentStep)
    }

    // MARK: - Steps

    private var experienceStep: some View {
        VStack(alignment: .leading, spacing: SonaraTheme.spacingLG) {
            VStack(alignment: .leading, spacing: SonaraTheme.spacingSM) {
                Text("Welcome to Sonara")
                    .font(SonaraTheme.largeTitle())
                    .foregroundStyle(SonaraTheme.textPrimary)

                Text("Have you mixed music before?")
                    .font(SonaraTheme.body())
                    .foregroundStyle(SonaraTheme.textSecondary)
            }

            VStack(spacing: SonaraTheme.spacingSM) {
                ForEach(MixingExperience.allCases) { experience in
                    SelectionCard(
                        title: experience.title,
                        subtitle: experience.subtitle,
                        isSelected: viewModel.selectedExperience == experience
                    ) {
                        viewModel.selectedExperience = experience
                    }
                }
            }
        }
    }

    private var welcomeStep: some View {
        VStack(spacing: SonaraTheme.spacingXL) {
            ZStack {
                Circle()
                    .fill(SonaraTheme.accentSoft)
                    .frame(width: 120, height: 120)

                Image(systemName: "waveform.circle.fill")
                    .font(.system(size: 56))
                    .foregroundStyle(SonaraTheme.heroGradient)
            }

            VStack(spacing: SonaraTheme.spacingMD) {
                Text("Train your ears to hear EQ like a mixing engineer.")
                    .font(SonaraTheme.title())
                    .foregroundStyle(SonaraTheme.textPrimary)
                    .multilineTextAlignment(.center)

                Text("Short listening exercises. Real feedback. No jargon.")
                    .font(SonaraTheme.body())
                    .foregroundStyle(SonaraTheme.textSecondary)
                    .multilineTextAlignment(.center)
            }
        }
    }

    // MARK: - Chrome

    private var progressIndicator: some View {
        HStack(spacing: SonaraTheme.spacingSM) {
            ForEach(OnboardingStep.allCases, id: \.rawValue) { step in
                Capsule()
                    .fill(step.rawValue <= viewModel.currentStep.rawValue ? SonaraTheme.accent : SonaraTheme.surfaceElevated)
                    .frame(height: 4)
            }
        }
    }

    private var footer: some View {
        VStack(spacing: SonaraTheme.spacingSM) {
            SonaraButton(
                title: viewModel.currentStep == .welcome ? "Start Learning" : "Continue",
                isEnabled: viewModel.canContinue
            ) {
                viewModel.advance()
            }

            if viewModel.currentStep == .welcome {
                SonaraButton(title: "Back", style: .ghost) {
                    viewModel.goBack()
                }
            }
        }
    }
}

#Preview {
    OnboardingView(progressStore: ProgressStore())
}
