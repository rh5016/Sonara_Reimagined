import SwiftUI

struct SelectionCard: View {
    let title: String
    var subtitle: String? = nil
    var detail: String? = nil
    var isSelected: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: SonaraTheme.spacingMD) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(SonaraTheme.headline())
                        .foregroundStyle(SonaraTheme.textPrimary)

                    if let subtitle {
                        Text(subtitle)
                            .font(SonaraTheme.callout())
                            .foregroundStyle(SonaraTheme.textSecondary)
                    }

                    if let detail {
                        Text(detail)
                            .font(SonaraTheme.caption())
                            .foregroundStyle(SonaraTheme.textTertiary)
                    }
                }

                Spacer()

                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 22))
                    .foregroundStyle(isSelected ? SonaraTheme.accent : SonaraTheme.textTertiary)
            }
            .padding(SonaraTheme.spacingMD)
            .background(isSelected ? SonaraTheme.accentSoft : SonaraTheme.surface)
            .clipShape(RoundedRectangle(cornerRadius: SonaraTheme.radiusMD, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: SonaraTheme.radiusMD, style: .continuous)
                    .stroke(isSelected ? SonaraTheme.accent.opacity(0.5) : SonaraTheme.border, lineWidth: 1)
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    VStack(spacing: 12) {
        SelectionCard(title: "Version A", isSelected: true, action: {})
        SelectionCard(title: "Low End", detail: "20–120 Hz", action: {})
    }
    .padding()
    .background(SonaraTheme.background)
}
