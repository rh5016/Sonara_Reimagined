import Foundation

enum MockLessonData {
    static let allLevels: [LessonLevel] = [
        LessonLevel(level: 1, title: "Volume & Loudness", subtitle: "Hear level differences", lessons: level1Lessons),
        LessonLevel(level: 2, title: "Brightness", subtitle: "Spot brighter mixes", lessons: level2Lessons),
        LessonLevel(level: 3, title: "Muddiness", subtitle: "Find the muddy mix", lessons: level3Lessons),
        LessonLevel(level: 4, title: "Harshness", subtitle: "Detect harsh frequencies", lessons: level4Lessons),
        LessonLevel(level: 5, title: "Presence", subtitle: "Feel the vocal forwardness", lessons: level5Lessons)
    ]

    static var allLessons: [Lesson] {
        allLevels.flatMap(\.lessons)
    }

    // MARK: - Level 1: Volume & Loudness

    private static let level1Lessons: [Lesson] = [
        Lesson(
            id: "l1-intro",
            level: 1,
            title: "Louder vs. Quieter",
            description: "Before EQ, learn to trust your ears on level. Small volume changes can trick you — this builds your baseline listening skills.",
            difficulty: .beginner,
            exercises: [
                Exercise(
                    id: "l1-e1",
                    type: .brighterMix,
                    question: "Which version sounds louder?",
                    audioExample: AudioExample(
                        profileA: .neutral,
                        profileB: .louder(by: 4)
                    ),
                    correctABChoice: .b,
                    correctFrequencyRange: nil,
                    explanation: "Version B is about 4 dB louder. When comparing mixes, always level-match first — otherwise louder often sounds 'better' even when it isn't.",
                    xpReward: 10
                ),
                Exercise(
                    id: "l1-e2",
                    type: .brighterMix,
                    question: "Which version sounds quieter?",
                    audioExample: AudioExample(
                        profileA: .quieter(by: 5),
                        profileB: .neutral
                    ),
                    correctABChoice: .a,
                    correctFrequencyRange: nil,
                    explanation: "Version A has reduced gain. Producers often A/B at matched loudness so they're comparing tone, not volume.",
                    xpReward: 10
                )
            ],
            completionXPReward: 25
        ),
        Lesson(
            id: "l1-eq-basics",
            level: 1,
            title: "What Is EQ?",
            description: "EQ shapes which frequencies you hear more or less. Let's start by boosting the low end and learning to hear it.",
            difficulty: .beginner,
            exercises: [
                Exercise(
                    id: "l1-e3",
                    type: .frequencyRecognition,
                    question: "Which frequency range was boosted?",
                    audioExample: AudioExample(
                        profileA: .boost(.lowEnd, amount: 7),
                        singleProfile: .boost(.lowEnd, amount: 7)
                    ),
                    correctABChoice: nil,
                    correctFrequencyRange: .lowEnd,
                    explanation: "A boost around 80 Hz adds weight and power — that's the low end. You'll feel it in kick drums and bass.",
                    xpReward: 15
                )
            ],
            completionXPReward: 25
        )
    ]

    // MARK: - Level 2: Brightness

    private static let level2Lessons: [Lesson] = [
        Lesson(
            id: "l2-bright-intro",
            level: 2,
            title: "Spot the Brighter Mix",
            description: "Brightness comes from more energy in the high frequencies — cymbals, air, and clarity feel more present.",
            difficulty: .beginner,
            exercises: [
                Exercise(
                    id: "l2-e1",
                    type: .brighterMix,
                    question: "Which version sounds brighter?",
                    audioExample: AudioExample(
                        profileA: .neutral,
                        profileB: .brightness(amount: 6)
                    ),
                    correctABChoice: .b,
                    correctFrequencyRange: nil,
                    explanation: "Version B has a high-shelf boost around 8–12 kHz. Brighter mixes feel more open, crisp, and 'airy'.",
                    xpReward: 15
                ),
                Exercise(
                    id: "l2-e2",
                    type: .brighterMix,
                    question: "Which version sounds brighter?",
                    audioExample: AudioExample(
                        profileA: .brightness(amount: 5),
                        profileB: .neutral
                    ),
                    correctABChoice: .a,
                    correctFrequencyRange: nil,
                    explanation: "Version A is brighter. High-frequency energy makes vocals and hi-hats cut through more clearly.",
                    xpReward: 15
                ),
                Exercise(
                    id: "l2-e3",
                    type: .frequencyRecognition,
                    question: "Which frequency range was boosted?",
                    audioExample: AudioExample(
                        profileA: .boost(.highEnd, amount: 6),
                        singleProfile: .boost(.highEnd, amount: 6)
                    ),
                    correctABChoice: nil,
                    correctFrequencyRange: .highEnd,
                    explanation: "Boosting the high end (6–20 kHz) adds sparkle and air. A little goes a long way — too much can sound thin.",
                    xpReward: 15
                )
            ],
            completionXPReward: 30
        )
    ]

    // MARK: - Level 3: Muddiness

    private static let level3Lessons: [Lesson] = [
        Lesson(
            id: "l3-muddy-intro",
            level: 3,
            title: "Find the Muddy Mix",
            description: "Muddiness builds up around 200–400 Hz. Too much low-mid energy makes mixes sound boxy and unclear.",
            difficulty: .beginner,
            exercises: [
                Exercise(
                    id: "l3-e1",
                    type: .muddierMix,
                    question: "Which version sounds muddier?",
                    audioExample: AudioExample(
                        profileA: .neutral,
                        profileB: .muddiness(amount: 7)
                    ),
                    correctABChoice: .b,
                    correctFrequencyRange: nil,
                    explanation: "Version B has boosted low-mids around 200–350 Hz. Muddy mixes feel thick and lose definition between instruments.",
                    xpReward: 15
                ),
                Exercise(
                    id: "l3-e2",
                    type: .muddierMix,
                    question: "Which version sounds muddier?",
                    audioExample: AudioExample(
                        profileA: .muddiness(amount: 6),
                        profileB: .neutral
                    ),
                    correctABChoice: .a,
                    correctFrequencyRange: nil,
                    explanation: "Version A is muddier. Cutting a few dB around 250 Hz is one of the most common mix fixes.",
                    xpReward: 15
                ),
                Exercise(
                    id: "l3-e3",
                    type: .frequencyRecognition,
                    question: "Which frequency range was boosted?",
                    audioExample: AudioExample(
                        profileA: .boost(.lowMid, amount: 7),
                        singleProfile: .boost(.lowMid, amount: 7)
                    ),
                    correctABChoice: nil,
                    correctFrequencyRange: .lowMid,
                    explanation: "The low-mid range (120–400 Hz) is where muddiness lives. Guitars, pianos, and vocals can all pile up here.",
                    xpReward: 15
                )
            ],
            completionXPReward: 30
        )
    ]

    // MARK: - Level 4: Harshness

    private static let level4Lessons: [Lesson] = [
        Lesson(
            id: "l4-harsh-intro",
            level: 4,
            title: "Detect Harshness",
            description: "Harshness often appears between 2–5 kHz. It's the frequency range that can make mixes feel painful or fatiguing.",
            difficulty: .beginner,
            exercises: [
                Exercise(
                    id: "l4-e1",
                    type: .brighterMix,
                    question: "Which version sounds harsher?",
                    audioExample: AudioExample(
                        profileA: .neutral,
                        profileB: .harshness(amount: 6)
                    ),
                    correctABChoice: .b,
                    correctFrequencyRange: nil,
                    explanation: "Version B boosts the 2.5–4 kHz range — classic harshness territory. Your ears fatigue faster on harsh mixes.",
                    xpReward: 15
                ),
                Exercise(
                    id: "l4-e2",
                    type: .frequencyRecognition,
                    question: "Which frequency range was boosted?",
                    audioExample: AudioExample(
                        profileA: .boost(.highMid, amount: 6),
                        singleProfile: .boost(.highMid, amount: 6)
                    ),
                    correctABChoice: nil,
                    correctFrequencyRange: .highMid,
                    explanation: "The high-mid range (2–6 kHz) controls bite and aggression. Great for cutting guitars — dangerous when overdone.",
                    xpReward: 15
                ),
                Exercise(
                    id: "l4-e3",
                    type: .frequencyRecognition,
                    question: "Which frequency range was boosted?",
                    audioExample: AudioExample(
                        profileA: .boost(.midrange, amount: 6),
                        singleProfile: .boost(.midrange, amount: 6)
                    ),
                    correctABChoice: nil,
                    correctFrequencyRange: .midrange,
                    explanation: "Midrange (400 Hz–2 kHz) is the body of most instruments. Boosting here adds warmth and fullness.",
                    xpReward: 15
                )
            ],
            completionXPReward: 30
        )
    ]

    // MARK: - Level 5: Presence

    private static let level5Lessons: [Lesson] = [
        Lesson(
            id: "l5-presence-intro",
            level: 5,
            title: "Feel the Presence",
            description: "Presence lives around 3–5 kHz. It's what makes vocals and lead instruments feel close and upfront in the mix.",
            difficulty: .beginner,
            exercises: [
                Exercise(
                    id: "l5-e1",
                    type: .brighterMix,
                    question: "Which version has more presence?",
                    audioExample: AudioExample(
                        profileA: .neutral,
                        profileB: .presence(amount: 6)
                    ),
                    correctABChoice: .b,
                    correctFrequencyRange: nil,
                    explanation: "Version B has a presence boost around 3–5 kHz. The mix feels more forward — like the singer stepped closer to you.",
                    xpReward: 15
                ),
                Exercise(
                    id: "l5-e2",
                    type: .brighterMix,
                    question: "Which version has more presence?",
                    audioExample: AudioExample(
                        profileA: .presence(amount: 5),
                        profileB: .neutral
                    ),
                    correctABChoice: .a,
                    correctFrequencyRange: nil,
                    explanation: "Version A has more presence. This range helps vocals sit on top of the mix without turning up overall volume.",
                    xpReward: 15
                ),
                Exercise(
                    id: "l5-e3",
                    type: .frequencyRecognition,
                    question: "Which frequency range was boosted?",
                    audioExample: AudioExample(
                        profileA: .boost(.highMid, amount: 5),
                        singleProfile: .boost(.highMid, amount: 5)
                    ),
                    correctABChoice: nil,
                    correctFrequencyRange: .highMid,
                    explanation: "Presence overlaps with the high-mid range. A gentle boost here adds clarity; too much sounds edgy.",
                    xpReward: 20
                )
            ],
            completionXPReward: 40
        )
    ]

    static func lesson(withID id: String) -> Lesson? {
        allLessons.first { $0.id == id }
    }

    static func nextIncompleteLesson(after completedIDs: Set<String>) -> Lesson? {
        allLessons.first { !completedIDs.contains($0.id) }
    }
}
