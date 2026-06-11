import Foundation

struct AudioExample: Codable, Equatable, Hashable, Identifiable {
    let id: String
    let profileA: EQProfile
    let profileB: EQProfile?
    let singleProfile: EQProfile?

    init(
        id: String = UUID().uuidString,
        profileA: EQProfile,
        profileB: EQProfile? = nil,
        singleProfile: EQProfile? = nil
    ) {
        self.id = id
        self.profileA = profileA
        self.profileB = profileB
        self.singleProfile = singleProfile
    }
}

struct Exercise: Identifiable, Codable, Equatable, Hashable {
    let id: String
    let type: ExerciseType
    let question: String
    let audioExample: AudioExample
    let correctABChoice: ABChoice?
    let correctFrequencyRange: FrequencyRange?
    let explanation: String
    let xpReward: Int

    var isABComparison: Bool {
        type == .brighterMix || type == .muddierMix
    }
}

struct Lesson: Identifiable, Codable, Equatable, Hashable {
    let id: String
    let level: Int
    let title: String
    let description: String
    let difficulty: LessonDifficulty
    let exercises: [Exercise]
    let completionXPReward: Int

    var totalXP: Int {
        exercises.reduce(0) { $0 + $1.xpReward } + completionXPReward
    }
}

struct LessonLevel: Identifiable {
    let level: Int
    let title: String
    let subtitle: String
    let lessons: [Lesson]

    var id: Int { level }
}
