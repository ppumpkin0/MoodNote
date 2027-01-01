//
//  EntryViewModel.swift
//  Davis_Aniyah_A4
//
//  Created by Aniyah on 11/15/26.
//
import SwiftUI
import Foundation
import Observation

@MainActor
@Observable
final class JournalViewModel {
    var entries: [JournalEntry] = SampleData.entries
    var isAnalyzing = false



    func titleExists(_ title: String) -> Bool {
        let candidate = title.trimmingCharacters(in: .whitespacesAndNewlines)
        return entries.contains {
            $0.title.trimmingCharacters(in: .whitespacesAndNewlines)
                .caseInsensitiveCompare(candidate) == .orderedSame
        }
    }


    @discardableResult
    func addEntry(title: String, body: String) -> Bool {
        let cleanTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanBody = body.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !titleExists(cleanTitle) else { return false }
        entries.insert(JournalEntry(title: cleanTitle, body: cleanBody), at: 0)
        return true
    }

    func removeEntries(at offsets: IndexSet) {
        let removedIDs = Set(offsets.map { entries[$0].id })
        entries.remove(atOffsets: offsets)
        for index in entries.indices {
            if case .match(let id, _, _) = entries[index].similarity, removedIDs.contains(id) {
                entries[index].similarity = .notComputed
            }
        }
    }

    func entry(withID id: UUID) -> JournalEntry? {
        entries.first { $0.id == id }
    }

    func analyzeAll() async {
        await analyze(ids: Set(entries.map(\.id)))
    }

    func analyzeEntry(id: UUID) async {
        await analyze(ids: [id])
    }

    private func analyze(ids: Set<UUID>) async {
        guard !isAnalyzing else { return }
        isAnalyzing = true
        defer { isAnalyzing = false }


        let snapshot = entries.filter { ids.contains($0.id) }
        let partials = await AnalysisService.analyzeLanguageAndSentiment(of: snapshot)

        for partial in partials {
            switch partial {
            case .language(let id, let code):
                if let i = entries.firstIndex(where: { $0.id == id }) {
                    entries[i].languageCode = code
                    entries[i].isAnalyzed = true
                }
            case .sentiment(let id, let score):
                if let i = entries.firstIndex(where: { $0.id == id }) {
                    entries[i].sentimentScore = score
                    entries[i].isAnalyzed = true
                }
            }
        }

        let targets = Set(entries.filter(\.isAnalyzed).map(\.id))
        let similarities = await AnalysisService.findSimilarEntries(among: entries, targets: targets)
        for (id, similarity) in similarities {
            if let i = entries.firstIndex(where: { $0.id == id }) {
                entries[i].similarity = similarity
            }
        }
    }
}
