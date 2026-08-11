//
//  JournalEntryTests.swift
//  Journaly
//
//  Created by Ibnu Taufick Ahraza on 8/10/26.
//

import Foundation
import Testing

@testable import Journaly

//bentuk bentuk pengujian
//1. #expect(throws:) { _ = try ... }    Operasi harus gagal dengan error tertentu
//2. let entry = try ... lalu #expect(...)    Operasi harus berhasil dan hasilnya diperiksa
//3. _ = try ...    Operasi harus berhasil; hasil object tidak perlu diperiksa

struct JournalEntryTests {
    @Test("Standard entry accept non-empty content")
    func acceptsValidStandardEntry() throws {
        let date = Date(timeIntervalSince1970: 1_000)
        
        //test yang bentuknya gini itu Mengharapkan berhasil tanpa memeriksa property
        //Object hasilnya tidak dibutuhkan sehingga dibuang memakai _
        //cocok untuk happy path paling dasar. Jika initializer melempar error, fungsi test yang memiliki throws otomatis gagal
        _ = try JournalEntry(
            id: UUID(), title: "Pagi yang tenang",
            body: "Udara pagi terasa ringan", kind: .standard,
            emotion: .enjoyment, createdAt: date,
            updatedAt: date, timedSession: nil
        )
    }
    
    @Test("Entry rejects white-space only content")
    func rejectsWhiteSpaceOnlyContent() {
        let date = Date(timeIntervalSince1970: 1_000)
        
        //test yang bentuknya gini itu code nya expect bahwa akan ada error terjadi dan dilempar
        // makannya ada throws: JournalEntry.ValidationError.emptyContent
        //_ = berarti object hasilnya tidak kita perlukan. Fokus test hanya pada error
        #expect(throws: JournalEntry.ValidationError.emptyContent) {
            _ = try JournalEntry(
                id: UUID(), title: "  ", body: "\n\t",
                kind: .standard, emotion: nil,
                createdAt: date, updatedAt: date,
                timedSession: nil
            )
        }
    }
    
    @Test("White-space only title becomes nil when body has content")
    func normalizeWhiteSpaceOnlyTitle() throws {
        let date = Date(timeIntervalSince1970: 1_000)
        
        //test yang bentuk gini itu ngarep kalau test nya berhasil, makannya ada ekspektasi keberhasilannya
        //#expect(entry.title == nil) ini ekspek kali isi judulnya itu nil
        // let entry Karena kita perlu membaca entry.title, hasil initializer disimpan
        let entry = try JournalEntry(
            id: UUID(), title: "  ", body: "Isi tetap valid",
            kind: .standard, emotion: nil,
            createdAt: date, updatedAt: date,
            timedSession: nil
        )
        
        #expect(entry.title == nil)
    }
    
    @Test("Entry reject updated date before created date")
    func rejectsUpdatedBeforeCreated() {
        let createdAt = Date(timeIntervalSince1970: 1_000)
        let updatedAt = Date(timeIntervalSince1970: 999)
        
        #expect(throws: JournalEntry.ValidationError.updatedBeforeCreated) {
            _ = try JournalEntry(
                id: UUID(), title: nil, body: "Isi valid",
                kind: .standard, emotion: nil,
                createdAt: createdAt, updatedAt: updatedAt,
                timedSession: nil
            )
        }
    }
    
//    @Test("Standard entry reject a timed session")
//    func standardRejectTimedSession() {
//        let date = Date(timeIntervalSince1970: 1_000)
//        let session = TimedSession(startedAt: date)
//        
//        #expect(throws: JournalEntry.ValidationError.unexpectedTimedSession) {
//            _ = try JournalEntry(
//                id: UUID(), title: nil, body: "Isi valid",
//                kind: .standard, emotion: nil,
//                createdAt: date, updatedAt: date,
//                timedSession: session
//            )
//        }
//    }
    
    @Test("Non-timed entries reject a timed session", arguments: [EntryKind.standard, .oneLine])
    func nonTimedEntryRejectsTimedSession(_ kind: EntryKind) {
        let date = Date(timeIntervalSince1970: 1_000)
        let session = TimedSession(startedAt: date)
        
        #expect(throws: JournalEntry.ValidationError.unexpectedTimedSession) {
            _ = try JournalEntry(
                id: UUID(), title: nil, body: "Isi valid",
                kind: kind, emotion: nil,
                createdAt: date, updatedAt: date,
                timedSession: session
            )
        }
    }
    
    @Test("Timed entry requires a session")
    func timedEntryRejectsMissingSession() {
        let date = Date(timeIntervalSince1970: 1_000)
        
        #expect(throws: JournalEntry.ValidationError.missingTimedSession) {
            _ = try JournalEntry(
                id: UUID(), title: nil, body: "Isi valid",
                kind: .timedFiveMinutes, emotion: nil,
                createdAt: date, updatedAt: date,
                timedSession: nil
            )
        }
    }
    
    @Test("Timed entry requires a completed session")
    func timedEntryRejectsUnfinishedSession() {
        let date = Date(timeIntervalSince1970: 1_000)
        let session = TimedSession(startedAt: date)
        
        #expect(throws: JournalEntry.ValidationError.unfinishedTimedSession) {
            _ = try JournalEntry(
                id: UUID(), title: nil, body: "Isi valid",
                kind: .timedFiveMinutes, emotion: nil,
                createdAt: date, updatedAt: date,
                timedSession: session
            )
        }
    }
    
    @Test("Timed entry accepts a completed session")
    func timedEntryAcceptsCompletedSession() throws{
        let start = Date(timeIntervalSince1970: 1_000)
        let end = Date(timeIntervalSince1970: 1_300)
        let session = TimedSession(startedAt: start, endedAt: end)
        
        _ = try JournalEntry(
            id: UUID(), title: nil, body: "Isi lima menit",
            kind: .timedFiveMinutes, emotion: nil,
            createdAt: start, updatedAt: end,
            timedSession: session
        )
    }
    
    @Test("One-line entry rejects a title")
    func oneLineRejectsTitle() {
        let date = Date(timeIntervalSince1970: 1_000)
        
        #expect(throws: JournalEntry.ValidationError.unexpectedTitle) {
            _ = try JournalEntry(
                id: UUID(), title: "Judul yang tidak valid",
                body: "Hari ini terasa menyenangkan.",
                kind: .oneLine, emotion: nil,
                createdAt: date, updatedAt: date,
                timedSession: nil
            )
        }
    }
    
    @Test("One-line entry stores body without title")
    func oneLineStoresBodyWithoutTitle() throws {
        let date = Date(timeIntervalSince1970: 1_000)
        
        let entry = try JournalEntry(
            id: UUID(), title: nil,
            body: "Hari ini terasa menyenangkan.",
            kind: .oneLine, emotion: nil,
            createdAt: date, updatedAt: date,
            timedSession: nil
        )
        
        #expect(entry.title == nil)
        #expect(entry.body == "Hari ini terasa menyenangkan.")
        #expect(entry.kind == .oneLine)
    }
    
    @Test("Standard entry accepts title-only content")
    func standardAcceptsTitleOnlyContent() throws {
        let date = Date(timeIntervalSince1970: 1_000)
        let originalTitle = "Pagi Yang Tenang"
        
        let entry = try JournalEntry(
            id: UUID(), title: originalTitle,
            body: " ",
            kind: .standard, emotion: nil,
            createdAt: date, updatedAt: date,
            timedSession: nil
        )
        
        #expect(entry.title == originalTitle)
    }
}
