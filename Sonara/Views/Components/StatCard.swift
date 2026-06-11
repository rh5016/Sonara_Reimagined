import SwiftUI

struct StatCard: View {
    let icon: String
    let value: String
    let label: String
    var accentColor: Color = SonaraTheme.accent

    var body: some View {
        VStack(alignment: .leading, spacing: SonaraTheme.spacingSM) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(accentColor)

            Text(value)
                .font(SonaraTheme.title2())
                .foregroundStyle(SonaraTheme.textPrimary)

            Text(label)
                .font(SonaraTheme.caption())
                .foregroundStyle(SonaraTheme.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(SonaraTheme.spacingMD)
        .background(SonaraTheme.surface)
        .clipShape(RoundedRectangle(cornerRadius: SonaraTheme.radiusMD, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: SonaraTheme.radiusMD, style: .continuous)
                .stroke(SonaraTheme.border, lineWidth: 1)
        }
    }
}

#Preview {
    HStack {
        StatCard(icon: "bolt.fill", value: "120", label: "Total XP")
        StatCard(icon: "flame.fill", value: "3", label: "Day streak", accentColor: SonaraTheme.streak)
    }
    .padding()
    .background(SonaraTheme.background)
}
