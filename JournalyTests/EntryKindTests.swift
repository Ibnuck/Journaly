//
//  EntryKindTests.swift
//  Journaly
//
//  Created by Ibnu Taufick Ahraza on 8/10/26.
//

import Testing

@testable import Journaly

struct EntryKindTests {
    @Test("Entry kinds have stable persistence identifiers")
    func stableIdentifiers() {
        #expect(EntryKind.standard.rawValue == "standard")
        #expect(EntryKind.oneLine.rawValue == "oneLine")
        #expect(EntryKind.timedFiveMinutes.rawValue == "timedFiveMinutes")
    }
    
    @Test("Entry kinds follow the writing-mode product order")
    func productOrder() {
        #expect(
            EntryKind.allCases == [
                .standard,
                .oneLine,
                .timedFiveMinutes
            ]
        )
    }
}
