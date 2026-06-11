import SwiftUI

struct ProfileView: View {
    @StateObject private var viewModel: ProfileViewModel

    init(progressStore: ProgressStore) {
        _viewModel = StateObject(wrappedValue: ProfileViewModel(progressStore: progressStore))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: SonaraTheme.spacingXL) {
                    header
                    statsGrid
                    experienceSection
                }
                .padding(.horizontal, SonaraTheme.spacingLG)
                .padding(.top, SonaraTheme.spacingMD)
                .padding(.bottom, SonaraTheme.spacingXXL)
            }
            .background(SonaraTheme.background)
            .navigationBarHidden(true)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: SonaraTheme.spacingSM) {
            Text("Profile")
                .font(SonaraTheme.largeTitle())
                .foregroundStyle(SonaraTheme.textPrimary)

            Text("Track your ear training journey")
                .font(SonaraTheme.body())
                .foregroundStyle(SonaraTheme.textSecondary)
        }
    }

    private var statsGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: SonaraTheme.spacingSM) {
            StatCard(
                icon: "checkmark.circle.fill",
                value: "\(viewModel.progress.lessonsCompleted)/\(viewModel.totalLessons)",
                label: "Lessons completed",
                accentColor: SonaraTheme.success
            )
            StatCard(
                icon: "target",
                value: String(format: "%.0f%%", viewModel.progress.accuracyPercentage),
                label: "Accuracy"
            )
            StatCard(
                icon: "bolt.fill",
                value: "\(viewModel.progress.totalXP)",
                label: "Total XP"
            )
            StatCard(
                icon: "flame.fill",
                value: "\(viewModel.progress.currentStreak)",
                label: "Current streak",
                accentColor: SonaraTheme.streak
            )
        }
    }

    private var experienceSection: some View {
        VStack(alignment: .leading, spacing: SonaraTheme.spacingMD) {
            Text("Your Stats")
                .font(SonaraTheme.title2())
                .foregroundStyle(SonaraTheme.textPrimary)

            VStack(spacing: SonaraTheme.spacingSM) {
                profileRow(label: "Player Level", value: "\(viewModel.progress.playerLevel)")
                profileRow(label: "Mixing Experience", value: viewModel.experienceTitle)
                profileRow(label: "Longest Streak", value: "\(viewModel.progress.longestStreak) days")
                profileRow(label: "Correct Answers", value: "\(viewModel.progress.totalCorrectAnswers)")
            }
            .padding(SonaraTheme.spacingMD)
            .background(SonaraTheme.surface)
            .clipShape(RoundedRectangle(cornerRadius: SonaraTheme.radiusMD, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: SonaraTheme.radiusMD, style: .continuous)
                    .stroke(SonaraTheme.border, lineWidth: 1)
            }
        }
    }

    private func profileRow(label: String, value: String) -> some View {
        HStack {
            Text(label)
                .font(SonaraTheme.callout())
                .foregroundStyle(SonaraTheme.textSecondary)
            Spacer()
            Text(value)
                .font(SonaraTheme.headline())
                .foregroundStyle(SonaraTheme.textPrimary)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ProfileView(progressStore: ProgressStore())
}
