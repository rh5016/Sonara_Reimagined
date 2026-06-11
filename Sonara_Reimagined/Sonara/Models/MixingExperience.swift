import Foundation

enum MixingExperience: String, Codable, CaseIterable, Identifiable {
    case never
    case aLittle
    case someExperience

    var id: String { rawValue }

    var title: String {
        switch self {
        case .never: return "Never"
        case .aLittle: return "A little"
        case .someExperience: return "Some experience"
        }
    }

    var subtitle: String {
        switch self {
        case .never: return "I'm just getting started"
        case .aLittle: return "I've tweaked a few tracks"
        case .someExperience: return "I've mixed several songs"
        }
    }
}
