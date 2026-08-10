//
//  TimedSessionTests.swift
//  Journaly
//
//  Created by Ibnu Taufick Ahraza on 8/10/26.
//

import Testing
import Foundation

@testable import Journaly

struct TimedSessionTests {
    @Test("Five-minute session derives time for an absolute deadline")
    func absoluteDeadline() {
        let start = Date(timeIntervalSince1970: 1_000)
        let session = TimedSession(startedAt: start)
        
        #expect(session.deadline == Date(timeIntervalSince1970: 1_300))
        #expect(session.remainingTime(at: Date(timeIntervalSince1970: 1_120)) == 180)
        #expect(session.remainingTime(at: Date(timeIntervalSince1970: 1_301)) == 0)
    }
    
    @Test("Complete session has no remaining time")
    func completedSession() {
        let start = Date(timeIntervalSince1970: 1_000)
        let end = Date(timeIntervalSince1970: 1_300)
        let session = TimedSession(startedAt: start, endedAt: end)
        
        #expect(session?.remainingTime(at: end) == 0)
    }
    
    @Test("Session rejects an end date earlier than its start")
    func rejectEndBeforeStart() {
        let start = Date(timeIntervalSince1970: 1_000)
        let invalidEnd = Date(timeIntervalSince1970: 900)
        
        #expect(TimedSession(startedAt: start, endedAt: invalidEnd) == nil)
    }
}
