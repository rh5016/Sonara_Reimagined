import SwiftUI

struct ProgressBar: View {
    let progress: Double
    var height: CGFloat = 6
    var accentColor: Color = SonaraTheme.accent

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(SonaraTheme.surfaceElevated)

                Capsule()
                    .fill(accentColor)
                    .frame(width: geometry.size.width * min(max(progress, 0), 1))
                    .animation(.easeInOut(duration: 0.35), value: progress)
            }
        }
        .frame(height: height)
    }
}

#Preview {
    ProgressBar(progress: 0.65)
        .padding()
        .background(SonaraTheme.background)
}
