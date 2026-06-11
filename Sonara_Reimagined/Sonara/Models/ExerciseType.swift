import Foundation

enum ExerciseType: String, Codable {
    case brighterMix
    case muddierMix
    case frequencyRecognition
}

enum ABChoice: String, Codable, CaseIterable, Identifiable {
    case a
    case b

    var id: String { rawValue }

    var label: String {
        switch self {
        case .a: return "Version A"
        case .b: return "Version B"
        }
    }
}

enum LessonDifficulty: String, Codable, CaseIterable {
    case beginner
    case intermediate

    var title: String {
        switch self {
        case .beginner: return "Beginner"
        case .intermediate: return "Intermediate"
        }
    }
}
