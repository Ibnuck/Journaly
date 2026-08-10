//
//  EmotionTests.swift
//  Journaly
//
//  Created by Ibnu Taufick Ahraza on 8/10/26.
//

import Testing

@testable import Journaly

struct EmotionTests {
    @Test("Emotion have stable persistence identifiers")
    func stableIdentifiers() {
        #expect(Emotion.anger.rawValue == "anger")
        #expect(Emotion.disgust.rawValue == "disgust")
        #expect(Emotion.fear.rawValue == "fear")
        #expect(Emotion.enjoyment.rawValue == "enjoyment")
        #expect(Emotion.sadness.rawValue == "sadness")
    }
}
