import SwiftUI

struct LessonCompleteView: View {
    let lesson: Lesson
    let earnedXP: Int
    let onDone: () -> Void

    var body: some View {
        VStack(spacing: SonaraTheme.spacingXL) {
            Spacer()

            VStack(spacing: SonaraTheme.spacingLG) {
                ZStack {
                    Circle()
                        .fill(SonaraTheme.accentSoft)
                        .frame(width: 110, height: 110)

                    Image(systemName: "star.fill")
                        .font(.system(size: 44))
                        .foregroundStyle(SonaraTheme.heroGradient)
                }

                VStack(spacing: SonaraTheme.spacingSM) {
                    Text("Lesson Complete!")
                        .font(SonaraTheme.title())
                        .foregroundStyle(SonaraTheme.textPrimary)

                    Text(lesson.title)
                        .font(SonaraTheme.headline())
                        .foregroundStyle(SonaraTheme.textSecondary)

                    Text("+\(earnedXP) XP earned")
                        .font(SonaraTheme.headline())
                        .foregroundStyle(SonaraTheme.accent)
                }
            }

            Spacer()

            SonaraButton(title: "Back to Home", action: onDone)
                .padding(.horizontal, SonaraTheme.spacingLG)
                .padding(.bottom, SonaraTheme.spacingXL)
        }
    }
}
