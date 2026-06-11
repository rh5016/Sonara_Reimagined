import SwiftUI

enum SonaraTheme {
    // MARK: - Colors

    static let background = Color(red: 0.06, green: 0.06, blue: 0.08)
    static let surface = Color(red: 0.11, green: 0.11, blue: 0.14)
    static let surfaceElevated = Color(red: 0.15, green: 0.15, blue: 0.19)
    static let border = Color.white.opacity(0.08)

    static let textPrimary = Color.white
    static let textSecondary = Color.white.opacity(0.62)
    static let textTertiary = Color.white.opacity(0.38)

    static let accent = Color(red: 0.45, green: 0.55, blue: 1.0)
    static let accentSoft = Color(red: 0.45, green: 0.55, blue: 1.0).opacity(0.15)

    static let success = Color(red: 0.30, green: 0.85, blue: 0.55)
    static let successSoft = Color(red: 0.30, green: 0.85, blue: 0.55).opacity(0.15)

    static let warning = Color(red: 1.0, green: 0.72, blue: 0.35)
    static let warningSoft = Color(red: 1.0, green: 0.72, blue: 0.35).opacity(0.15)

    static let streak = Color(red: 1.0, green: 0.55, blue: 0.25)

    // MARK: - Gradients

    static let heroGradient = LinearGradient(
        colors: [
            Color(red: 0.25, green: 0.30, blue: 0.75),
            Color(red: 0.45, green: 0.55, blue: 1.0),
            Color(red: 0.55, green: 0.45, blue: 0.95)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let cardGradient = LinearGradient(
        colors: [
            Color.white.opacity(0.06),
            Color.white.opacity(0.02)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    // MARK: - Spacing

    static let spacingXS: CGFloat = 4
    static let spacingSM: CGFloat = 8
    static let spacingMD: CGFloat = 16
    static let spacingLG: CGFloat = 24
    static let spacingXL: CGFloat = 32
    static let spacingXXL: CGFloat = 48

    // MARK: - Radius

    static let radiusSM: CGFloat = 10
    static let radiusMD: CGFloat = 16
    static let radiusLG: CGFloat = 24
    static let radiusXL: CGFloat = 32

    // MARK: - Typography

    static func largeTitle() -> Font { .system(size: 34, weight: .bold, design: .rounded) }
    static func title() -> Font { .system(size: 28, weight: .bold, design: .rounded) }
    static func title2() -> Font { .system(size: 22, weight: .semibold, design: .rounded) }
    static func headline() -> Font { .system(size: 17, weight: .semibold, design: .rounded) }
    static func body() -> Font { .system(size: 16, weight: .regular, design: .default) }
    static func callout() -> Font { .system(size: 15, weight: .medium, design: .default) }
    static func caption() -> Font { .system(size: 13, weight: .medium, design: .default) }
    static func caption2() -> Font { .system(size: 11, weight: .semibold, design: .rounded) }
}
