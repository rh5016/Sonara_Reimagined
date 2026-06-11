import Foundation

enum FrequencyRange: String, Codable, CaseIterable, Identifiable {
    case lowEnd
    case lowMid
    case midrange
    case highMid
    case highEnd

    var id: String { rawValue }

    var title: String {
        switch self {
        case .lowEnd: return "Low End"
        case .lowMid: return "Low Mid"
        case .midrange: return "Midrange"
        case .highMid: return "High Mid"
        case .highEnd: return "High End"
        }
    }

    var frequencyDescription: String {
        switch self {
        case .lowEnd: return "20–120 Hz"
        case .lowMid: return "120–400 Hz"
        case .midrange: return "400 Hz–2 kHz"
        case .highMid: return "2–6 kHz"
        case .highEnd: return "6–20 kHz"
        }
    }
}
