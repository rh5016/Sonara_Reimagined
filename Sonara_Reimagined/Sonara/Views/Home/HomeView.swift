import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel: HomeViewModel
    let audioService: AudioService
    @State private var selectedLesson: Lesson?

    init(progressStore: ProgressStore, audioService: AudioService) {
        _viewModel = StateObject(wrappedValue: HomeViewModel(progressStore: progressStore))
        self.audioService = audioService
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: SonaraTheme.spacingXL) {
                    header
                    statsRow
                    continueLearning
                    roadmap
                }
                .padding(.horizontal, SonaraTheme.spacingLG)
                .padding(.top, SonaraTheme.spacingMD)
                .padding(.bottom, SonaraTheme.spacingXXL)
            }
            .background(SonaraTheme.background)
            .navigationBarHidden(true)
            .navigationDestination(item: $selectedLesson) { lesson in
                LessonView(
                    lesson: lesson,
                    progressStore: viewModel.progressStore,
                    audioService: audioService
                )
            }
        }
    }

    // MARK: - Sections

    private var header: some View {
        VStack(alignment: .leading, spacing: SonaraTheme.spacingSM) {
            Text("Sonara")
                .font(SonaraTheme.caption())
                .foregroundStyle(SonaraTheme.textTertiary)
                .textCase(.uppercase)
                .tracking(1.2)

            Text("Level \(viewModel.progress.playerLevel)")
                .font(SonaraTheme.largeTitle())
                .foregroundStyle(SonaraTheme.textPrimary)

            VStack(alignment: .leading, spacing: SonaraTheme.spacingXS) {
                HStack {
                    Text("\(viewModel.progress.totalXP % 100) / 100 XP")
                        .font(SonaraTheme.caption())
                        .foregroundStyle(SonaraTheme.textSecondary)
                    Spacer()
                    Text("\(viewModel.progress.xpUntilNextLevel) XP to next level")
                        .font(SonaraTheme.caption())
                        .foregroundStyle(SonaraTheme.textTertiary)
                }
                ProgressBar(progress: viewModel.progress.xpProgressInCurrentLevel)
            }
        }
    }

    private var statsRow: some View {
        HStack(spacing: SonaraTheme.spacingSM) {
            StatCard(
                icon: "bolt.fill",
                value: "\(viewModel.progress.totalXP)",
                label: "Total XP"
            )
            StatCard(
                icon: "flame.fill",
                value: "\(viewModel.progress.currentStreak)",
                label: "Day streak",
                accentColor: SonaraTheme.streak
            )
        }
    }

    private var continueLearning: some View {
        Group {
            if let lesson = viewModel.continueLesson {
                VStack(alignment: .leading, spacing: SonaraTheme.spacingMD) {
                    Text("Continue Learning")
                        .font(SonaraTheme.title2())
                        .foregroundStyle(SonaraTheme.textPrimary)

                    Button {
                        selectedLesson = lesson
                    } label: {
                        HStack(spacing: SonaraTheme.spacingMD) {
                            VStack(alignment: .leading, spacing: 6) {
                                Text(lesson.title)
                                    .font(SonaraTheme.headline())
                                    .foregroundStyle(.white)

                                Text(lesson.description)
                                    .font(SonaraTheme.caption())
                                    .foregroundStyle(.white.opacity(0.75))
                                    .lineLimit(2)
                                    .multilineTextAlignment(.leading)
                            }

                            Spacer()

                            Image(systemName: "play.fill")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(.white)
                                .padding(14)
                                .background(Color.white.opacity(0.15))
                                .clipShape(Circle())
                        }
                        .padding(SonaraTheme.spacingLG)
                        .background(SonaraTheme.heroGradient)
                        .clipShape(RoundedRectangle(cornerRadius: SonaraTheme.radiusLG, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var roadmap: some View {
        VStack(alignment: .leading, spacing: SonaraTheme.spacingLG) {
            Text("Lesson Roadmap")
                .font(SonaraTheme.title2())
                .foregroundStyle(SonaraTheme.textPrimary)

            ForEach(viewModel.levels) { level in
                VStack(alignment: .leading, spacing: SonaraTheme.spacingMD) {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Level \(level.level)")
                                .font(SonaraTheme.caption2())
                                .foregroundStyle(SonaraTheme.accent)
                                .textCase(.uppercase)
                                .tracking(0.8)

                            Text(level.title)
                                .font(SonaraTheme.headline())
                                .foregroundStyle(SonaraTheme.textPrimary)

                            Text(level.subtitle)
                                .font(SonaraTheme.caption())
                                .foregroundStyle(SonaraTheme.textSecondary)
                        }

                        Spacer()

                        Text("\(viewModel.completedCount(in: level))/\(level.lessons.count)")
                            .font(SonaraTheme.caption())
                            .foregroundStyle(SonaraTheme.textTertiary)
                    }

                    VStack(spacing: SonaraTheme.spacingSM) {
                        ForEach(level.lessons) { lesson in
                            LessonRoadmapCard(
                                lesson: lesson,
                                isCompleted: viewModel.isLessonCompleted(lesson),
                                isLocked: viewModel.isLessonLocked(lesson)
                            ) {
                                selectedLesson = lesson
                            }
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    HomeView(progressStore: ProgressStore(), audioService: AudioService())
}
