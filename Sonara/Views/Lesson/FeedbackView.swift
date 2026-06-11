import SwiftUI

struct FeedbackView: View {
    let isCorrect: Bool
    let explanation: String
    let xpEarned: Int
    let onContinue: () -> Void
    let onRetry: () -> Void

    var body: some View {
        VStack(spacing: SonaraTheme.spacingXL) {
            Spacer()

            VStack(spacing: SonaraTheme.spacingLG) {
                ZStack {
                    Circle()
                        .fill(isCorrect ? SonaraTheme.successSoft : SonaraTheme.warningSoft)
                        .frame(width: 96, height: 96)

                    Image(systemName: isCorrect ? "checkmark" : "arrow.counterclockwise")
                        .font(.system(size: 36, weight: .semibold))
                        .foregroundStyle(isCorrect ? SonaraTheme.success : SonaraTheme.warning)
                }

                VStack(spacing: SonaraTheme.spacingSM) {
                    Text(isCorrect ? "Correct!" : "Not quite")
                        .font(SonaraTheme.title())
                        .foregroundStyle(SonaraTheme.textPrimary)

                    if isCorrect, xpEarned > 0 {
                        Text("+\(xpEarned) XP")
                            .font(SonaraTheme.headline())
                            .foregroundStyle(SonaraTheme.success)
                    }
                }

                Text(explanation)
                    .font(SonaraTheme.body())
                    .foregroundStyle(SonaraTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, SonaraTheme.spacingLG)
            }

            Spacer()

            VStack(spacing: SonaraTheme.spacingSM) {
                SonaraButton(title: isCorrect ? "Continue" : "Try Again") {
                    if isCorrect {
                        onContinue()
                    } else {
                        onRetry()
                    }
                }

                if !isCorrect {
                    SonaraButton(title: "Replay Examples", style: .secondary) {
                        onRetry()
                    }
                }
            }
            .padding(.horizontal, SonaraTheme.spacingLG)
            .padding(.bottom, SonaraTheme.spacingXL)
        }
    }
}

#Preview {
    FeedbackView(
        isCorrect: true,
        explanation: "Version B has a high-shelf boost around 8–12 kHz.",
        xpEarned: 15,
        onContinue: {},
        onRetry: {}
    )
    .background(SonaraTheme.background)
}
