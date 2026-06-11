import Foundation

/// Describes an EQ configuration applied during playback.
/// Gain values are in decibels; frequency is in Hz.
struct EQBand: Codable, Equatable, Hashable {
    let frequency: Float
    let gain: Float
    let bandwidth: Float
}

struct EQProfile: Codable, Equatable, Hashable {
    let bands: [EQBand]
    let masterGain: Float

    static let neutral = EQProfile(bands: [], masterGain: 0)

    static func boost(_ range: FrequencyRange, amount: Float = 6) -> EQProfile {
        let band: EQBand
        switch range {
        case .lowEnd:
            band = EQBand(frequency: 80, gain: amount, bandwidth: 1.0)
        case .lowMid:
            band = EQBand(frequency: 250, gain: amount, bandwidth: 1.2)
        case .midrange:
            band = EQBand(frequency: 1000, gain: amount, bandwidth: 1.0)
        case .highMid:
            band = EQBand(frequency: 3500, gain: amount, bandwidth: 1.2)
        case .highEnd:
            band = EQBand(frequency: 10000, gain: amount, bandwidth: 0.8)
        }
        return EQProfile(bands: [band], masterGain: 0)
    }

    static func brightness(amount: Float = 5) -> EQProfile {
        EQProfile(
            bands: [
                EQBand(frequency: 8000, gain: amount, bandwidth: 0.7),
                EQBand(frequency: 12000, gain: amount * 0.6, bandwidth: 0.5)
            ],
            masterGain: 0
        )
    }

    static func muddiness(amount: Float = 6) -> EQProfile {
        EQProfile(
            bands: [
                EQBand(frequency: 200, gain: amount, bandwidth: 1.4),
                EQBand(frequency: 350, gain: amount * 0.7, bandwidth: 1.0)
            ],
            masterGain: 0
        )
    }

    static func harshness(amount: Float = 5) -> EQProfile {
        EQProfile(
            bands: [
                EQBand(frequency: 2500, gain: amount, bandwidth: 1.5),
                EQBand(frequency: 4000, gain: amount * 0.8, bandwidth: 1.2)
            ],
            masterGain: 0
        )
    }

    static func presence(amount: Float = 5) -> EQProfile {
        EQProfile(
            bands: [
                EQBand(frequency: 3000, gain: amount, bandwidth: 1.0),
                EQBand(frequency: 5000, gain: amount * 0.5, bandwidth: 0.8)
            ],
            masterGain: 0
        )
    }

    static func louder(by amount: Float = 3) -> EQProfile {
        EQProfile(bands: [], masterGain: amount)
    }

    static func quieter(by amount: Float = 3) -> EQProfile {
        EQProfile(bands: [], masterGain: -amount)
    }
}
