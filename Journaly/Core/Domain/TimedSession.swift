//
//  TimedSession.swift
//  Journaly
//
//  Created by Ibnu Taufick Ahraza on 8/10/26.
//

import Foundation

nonisolated struct TimedSession: Equatable {
    static let duration: TimeInterval = 300
    
    let startedAt: Date
    let endedAt: Date?
    
    init(startedAt: Date) {
        self.startedAt = startedAt
        self.endedAt = nil
    }
    
    init?(startedAt: Date, endedAt: Date) {
        guard endedAt >= startedAt else { return nil }
        
        self.startedAt = startedAt
        self.endedAt = endedAt
    }
    
    var deadline: Date {
        startedAt.addingTimeInterval(Self.duration)
    }
    
    func remainingTime(at date: Date) -> TimeInterval {
        guard endedAt == nil else { return 0 }
        return max(0, deadline.timeIntervalSince(date))
    }
}
