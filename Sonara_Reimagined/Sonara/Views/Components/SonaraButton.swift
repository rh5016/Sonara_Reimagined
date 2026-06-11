import SwiftUI

struct SonaraButton: View {
    enum Style {
        case primary
        case secondary
        case ghost
    }

    let title: String
    var style: Style = .primary
    var isEnabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(SonaraTheme.headline())
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .foregroundStyle(foregroundColor)
                .background(background)
                .clipShape(RoundedRectangle(cornerRadius: SonaraTheme.radiusMD, style: .continuous))
                .overlay {
                    if style == .secondary {
                        RoundedRectangle(cornerRadius: SonaraTheme.radiusMD, style: .continuous)
                            .stroke(SonaraTheme.border, lineWidth: 1)
                    }
                }
        }
        .buttonStyle(.plain)
        .opacity(isEnabled ? 1 : 0.45)
        .disabled(!isEnabled)
    }

    private var foregroundColor: Color {
        switch style {
        case .primary: return .white
        case .secondary, .ghost: return SonaraTheme.textPrimary
        }
    }

    @ViewBuilder
    private var background: some View {
        switch style {
        case .primary:
            SonaraTheme.heroGradient
        case .secondary:
            SonaraTheme.surface
        case .ghost:
            Color.clear
        }
    }
}

#Preview {
    VStack(spacing: 12) {
        SonaraButton(title: "Continue", action: {})
        SonaraButton(title: "Secondary", style: .secondary, action: {})
    }
    .padding()
    .background(SonaraTheme.background)
}
