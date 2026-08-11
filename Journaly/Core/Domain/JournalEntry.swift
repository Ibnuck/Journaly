//
//  JournalEntry.swift
//  Journaly
//
//  Created by Ibnu Taufick Ahraza on 8/10/26.
//

import Foundation

nonisolated struct JournalEntry: Equatable {
    enum ValidationError: Error, Equatable {
        case emptyContent
        case updatedBeforeCreated
        case unexpectedTimedSession
        case missingTimedSession
        case unfinishedTimedSession
        case unexpectedTitle
    }
    
    let id: UUID
    let title: String?
    let body: String
    let kind: EntryKind
    let emotion: Emotion?
    let createdAt: Date
    let updatedAt: Date
    let timedSession: TimedSession?
    
    init(
        id: UUID,
        title: String?,
        body: String,
        kind: EntryKind,
        emotion: Emotion?,
        createdAt: Date,
        updatedAt: Date,
        timedSession: TimedSession?
    ) throws {
        let trimmedTitle = title?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let trimmedBody = body.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedTitle.isEmpty || !trimmedBody.isEmpty else {
            throw ValidationError.emptyContent
        }
        
        guard updatedAt >= createdAt else {
            throw ValidationError.updatedBeforeCreated
        }
        
        guard kind != .oneLine || trimmedTitle.isEmpty else {
            throw ValidationError.unexpectedTitle
        }
        
        guard kind == .timedFiveMinutes || timedSession == nil else {
            throw ValidationError.unexpectedTimedSession
        }
        
        if kind == .timedFiveMinutes {
            guard let timedSession = timedSession else {
                throw ValidationError.missingTimedSession
            }
            guard timedSession.endedAt != nil else {
                throw ValidationError.unfinishedTimedSession
            }
        }
        
        self.id = id
        self.title = trimmedTitle.isEmpty ? nil : title
        self.body = body
        self.kind = kind
        self.emotion = emotion
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.timedSession = timedSession
    }
}
