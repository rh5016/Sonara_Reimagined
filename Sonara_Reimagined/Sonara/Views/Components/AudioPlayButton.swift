import SwiftUI

struct AudioPlayButton: View {
    let label: String
    var isActive: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: SonaraTheme.spacingSM) {
                ZStack {
                    Circle()
                        .fill(isActive ? SonaraTheme.accentSoft : SonaraTheme.surfaceElevated)
                        .frame(width: 72, height: 72)

                    Circle()
                        .stroke(isActive ? SonaraTheme.accent : SonaraTheme.border, lineWidth: 1.5)
                        .frame(width: 72, height: 72)

                    Image(systemName: isActive ? "waveform" : "play.fill")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundStyle(isActive ? SonaraTheme.accent : SonaraTheme.textPrimary)
                        .symbolEffect(.variableColor.iterative, isActive: isActive)
                }

                Text(label)
                    .font(SonaraTheme.caption())
                    .foregroundStyle(isActive ? SonaraTheme.accent : SonaraTheme.textSecondary)
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    HStack {
        AudioPlayButton(label: "Version A", isActive: true, action: {})
        AudioPlayButton(label: "Version B", action: {})
    }
    .padding()
    .background(SonaraTheme.background)
}
