# Sonara

A Duolingo-style ear training app for beginner music producers. Sonara teaches you to identify and understand EQ changes through short, interactive listening exercises.

## Features

- **Onboarding** — Experience-level questionnaire and intro to EQ ear training
- **Lesson engine** — Reusable lesson models with mock data across 5 levels
- **Exercise types**
  - Identify the brighter mix (A/B comparison)
  - Identify the muddier mix (A/B comparison)
  - Frequency recognition (boosted range quiz)
- **Feedback** — Explanations, retry support, and XP rewards
- **Gamification** — XP, player levels, daily streaks, lesson completion tracking
- **Audio** — `AVAudioEngine` with real-time `AVAudioUnitEQ` processing and looping playback

## Requirements

- Xcode 15+
- iOS 17+
- iPhone or iPad

## Getting Started

1. Open `Sonara.xcodeproj` in Xcode
2. Select your development team in Signing & Capabilities
3. Choose an iOS Simulator or connected device
4. Run (⌘R)

Use headphones for the best ear training experience.

## Architecture

```
Sonara/
├── App/              # App entry point
├── Design/           # Theme, colors, typography
├── Models/           # Lesson, Exercise, UserProgress, EQ profiles
├── Data/             # Mock lesson content
├── Services/         # AudioService, ProgressStore
├── ViewModels/       # MVVM view models
└── Views/            # SwiftUI screens and components
```

**MVVM** — Views observe ViewModels; services handle audio and persistence.

**Audio** — Training audio is generated programmatically and processed through a 6-band parametric EQ. A/B comparisons switch EQ profiles in real time — no bundled audio files required, and the architecture supports future real-time EQ interaction.

**Progress** — Stored locally via `UserDefaults`.

## Lesson Roadmap

| Level | Topic |
|-------|-------|
| 1 | Volume & Loudness |
| 2 | Brightness |
| 3 | Muddiness |
| 4 | Harshness |
| 5 | Presence |

## Future Extensions

- Real-time EQ interaction
- Upload-your-own-track analysis
- AI coaching
- Compression, reverb, stereo width, and mastering concepts

## License

Proprietary — Sonara
