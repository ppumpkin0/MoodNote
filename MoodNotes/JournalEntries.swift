//
//  JournalEntries.swift
//  Davis_Aniyah_A4
//
//  Created by Aniyah on 11/19/26.
//

import Foundation


nonisolated enum Similarity: Hashable, Sendable {
    case notComputed
    case unavailable
    case match(id: UUID, title: String, distance: Double)
}

nonisolated struct JournalEntry: Identifiable, Hashable, Sendable {
    static let unavailableText = "Analysis Unavailable"

    let id: UUID
    var title: String
    var body: String
    let date: Date
    var isAnalyzed = false
    var languageCode: String?
    var sentimentScore: Double?
    var similarity: Similarity = .notComputed

    init(id: UUID = UUID(), title: String, body: String, date: Date = .now) {
        self.id = id
        self.title = title
        self.body = body
        self.date = date
    }



    var preview: String {
        body.count > 50 ? String(body.prefix(50)) + "…" : body
    }

    var statusText: String { isAnalyzed ? "Analyzed" : "Not Analyzed" }

    var dateText: String { date.formatted(date: .abbreviated, time: .shortened) }

    var languageText: String {
        guard let code = languageCode else { return Self.unavailableText }
        return Locale.current.localizedString(forLanguageCode: code)?.capitalized ?? code
    }

    var sentimentScoreText: String {
        guard let score = sentimentScore else { return Self.unavailableText }
        return String(format: "%.2f", score)
    }

    var sentimentLabel: String {
        guard let score = sentimentScore else { return Self.unavailableText }
        if score > 0.20 { return "Positive" }
        if score < -0.20 { return "Negative" }
        return "Neutral"
    }
}
