import AVFoundation
import Foundation

enum AudioPlaybackVersion {
    case a
    case b
    case single
}

@MainActor
final class AudioService: ObservableObject {
    @Published private(set) var isPlaying = false
    @Published private(set) var currentVersion: AudioPlaybackVersion?

    private let engine = AVAudioEngine()
    private let playerNode = AVAudioPlayerNode()
    private let eqNode = AVAudioUnitEQ(numberOfBands: 6)
    private var audioBuffer: AVAudioPCMBuffer?
    private var currentExample: AudioExample?
    private var loopTimer: Timer?

    init() {
        configureSession()
        setupEngine()
    }

    // MARK: - Public API

    func play(example: AudioExample, version: AudioPlaybackVersion) {
        stop()

        currentExample = example
        let profile = profile(for: example, version: version)

        apply(profile: profile)
        scheduleLoop()

        if !engine.isRunning {
            try? engine.start()
        }

        playerNode.play()
        isPlaying = true
        currentVersion = version
    }

    func toggleAB(example: AudioExample) {
        guard let current = currentVersion else {
            play(example: example, version: .a)
            return
        }

        switch current {
        case .a:
            play(example: example, version: .b)
        case .b:
            play(example: example, version: .a)
        case .single:
            play(example: example, version: .single)
        }
    }

    func stop() {
        loopTimer?.invalidate()
        loopTimer = nil
        playerNode.stop()
        isPlaying = false
        currentVersion = nil
    }

    func teardown() {
        stop()
        engine.stop()
    }

    // MARK: - Private

    private func configureSession() {
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .default, options: [.mixWithOthers])
        try? session.setActive(true)
    }

    private func setupEngine() {
        engine.attach(playerNode)
        engine.attach(eqNode)

        let format = AVAudioFormat(standardFormatWithSampleRate: 44_100, channels: 2)!
        audioBuffer = generateTrainingBuffer(format: format, duration: 4.0)

        engine.connect(playerNode, to: eqNode, format: format)
        engine.connect(eqNode, to: engine.mainMixerNode, format: format)

        resetEQBands()
        engine.prepare()
    }

    private func profile(for example: AudioExample, version: AudioPlaybackVersion) -> EQProfile {
        switch version {
        case .a:
            return example.profileA
        case .b:
            return example.profileB ?? example.profileA
        case .single:
            return example.singleProfile ?? example.profileA
        }
    }

    private func apply(profile: EQProfile) {
        resetEQBands()

        for (index, band) in profile.bands.prefix(eqNode.bands.count).enumerated() {
            let eqBand = eqNode.bands[index]
            eqBand.filterType = .parametric
            eqBand.frequency = band.frequency
            eqBand.bandwidth = band.bandwidth
            eqBand.gain = band.gain
            eqBand.bypass = false
        }

        engine.mainMixerNode.outputVolume = pow(10, profile.masterGain / 20)
    }

    private func resetEQBands() {
        for band in eqNode.bands {
            band.filterType = .parametric
            band.frequency = 1000
            band.bandwidth = 1.0
            band.gain = 0
            band.bypass = true
        }
        engine.mainMixerNode.outputVolume = 1.0
    }

    private func scheduleLoop() {
        guard let buffer = audioBuffer else { return }

        playerNode.scheduleBuffer(buffer, at: nil, options: .interrupts) { [weak self] in
            Task { @MainActor in
                guard let self, self.isPlaying else { return }
                self.scheduleLoop()
            }
        }
    }

    /// Generates a musical training signal — layered tones and filtered noise
    /// that respond clearly to EQ changes.
    private func generateTrainingBuffer(format: AVAudioFormat, duration: TimeInterval) -> AVAudioPCMBuffer? {
        guard let buffer = AVAudioPCMBuffer(
            pcmFormat: format,
            frameCapacity: AVAudioFrameCount(format.sampleRate * duration)
        ) else { return nil }

        let frameCount = Int(format.sampleRate * duration)
        buffer.frameLength = AVAudioFrameCount(frameCount)

        guard let left = buffer.floatChannelData?[0],
              let right = buffer.floatChannelData?[1] else { return nil }

        let sampleRate = Float(format.sampleRate)
        let frequencies: [Float] = [110, 220, 330, 440, 554, 659, 880]

        for frame in 0..<frameCount {
            let time = Float(frame) / sampleRate
            var sample: Float = 0

            for (index, freq) in frequencies.enumerated() {
                let amplitude: Float = 0.12 / Float(frequencies.count)
                let detune = Float(index) * 0.003
                sample += amplitude * sin(2 * .pi * freq * (1 + detune) * time)
            }

            // Pink-ish noise layer for broadband EQ perception
            let noise = Float.random(in: -0.04...0.04)
            sample += noise

            // Gentle envelope to avoid clicks on loop
            let loopPosition = Float(frame) / Float(frameCount)
            let envelope = sin(loopPosition * .pi)

            let value = sample * envelope * 0.85
            left[frame] = value
            right[frame] = value * 0.98
        }

        return buffer
    }
}
