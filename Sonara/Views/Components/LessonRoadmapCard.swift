import SwiftUI

struct LessonRoadmapCard: View {
    let lesson: Lesson
    var isCompleted: Bool = false
    var isLocked: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: SonaraTheme.spacingMD) {
                ZStack {
                    Circle()
                        .fill(statusColor.opacity(0.15))
                        .frame(width: 44, height: 44)

                    Image(systemName: statusIcon)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(statusColor)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(lesson.title)
                        .font(SonaraTheme.headline())
                        .foregroundStyle(isLocked ? SonaraTheme.textTertiary : SonaraTheme.textPrimary)

                    Text(lesson.description)
                        .font(SonaraTheme.caption())
                        .foregroundStyle(SonaraTheme.textSecondary)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                }

                Spacer()

                if !isLocked {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(SonaraTheme.textTertiary)
                }
            }
            .padding(SonaraTheme.spacingMD)
            .background(SonaraTheme.surface)
            .clipShape(RoundedRectangle(cornerRadius: SonaraTheme.radiusMD, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: SonaraTheme.radiusMD, style: .continuous)
                    .stroke(SonaraTheme.border, lineWidth: 1)
            }
        }
        .buttonStyle(.plain)
        .disabled(isLocked)
        .opacity(isLocked ? 0.55 : 1)
    }

    private var statusIcon: String {
        if isLocked { return "lock.fill" }
        if isCompleted { return "checkmark" }
        return "headphones"
    }

    private var statusColor: Color {
        if isLocked { return SonaraTheme.textTertiary }
        if isCompleted { return SonaraTheme.success }
        return SonaraTheme.accent
    }
}

#Preview {
    LessonRoadmapCard(
        lesson: MockLessonData.allLessons[0],
        isCompleted: false,
        isLocked: false,
        action: {}
    )
    .padding()
    .background(SonaraTheme.background)
}
