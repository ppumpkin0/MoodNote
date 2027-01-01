import Foundation
import NaturalLanguage


nonisolated enum AnalysisService {

    enum PartialResult: Sendable {
        case language(id: UUID, code: String?)
        case sentiment(id: UUID, score: Double?)
    }



    static func detectLanguage(in text: String) -> String? {
        let recognizer = NLLanguageRecognizer()
        recognizer.processString(text)
        guard let language = recognizer.dominantLanguage, language != .undetermined else {
            return nil
        }
        return language.rawValue
    }

    static func sentimentScore(for text: String) -> Double? {
        let tagger = NLTagger(tagSchemes: [.sentimentScore])
        tagger.string = text
        let (tag, _) = tagger.tag(at: text.startIndex, unit: .paragraph, scheme: .sentimentScore)
        guard let raw = tag?.rawValue, let score = Double(raw) else { return nil }
        return score
    }

 
    static func analyzeLanguageAndSentiment(of entries: [JournalEntry]) async -> [PartialResult] {
        await withTaskGroup(of: PartialResult.self) { group in
            for entry in entries {
                let id = entry.id
                let text = entry.body

                group.addTask { .language(id: id, code: detectLanguage(in: text)) }
                group.addTask { .sentiment(id: id, score: sentimentScore(for: text)) }
            }

            var results: [PartialResult] = []
            for await result in group {
                results.append(result)
            }
            return results
        }
    }

 
    static func findSimilarEntries(among entries: [JournalEntry],
                                   targets: Set<UUID>) async -> [UUID: Similarity] {
        var embeddings: [String: NLEmbedding] = [:]
        var results: [UUID: Similarity] = [:]

        for entry in entries where targets.contains(entry.id) {
            guard let code = entry.languageCode else {
                results[entry.id] = .unavailable
                continue
            }

            let embedding: NLEmbedding
            if let cached = embeddings[code] {
                embedding = cached
            } else if let loaded = NLEmbedding.sentenceEmbedding(for: NLLanguage(rawValue: code)) {
                embeddings[code] = loaded
                embedding = loaded
            } else {
                results[entry.id] = .unavailable
                continue
            }

            var best: (id: UUID, title: String, distance: Double)?
            for other in entries where other.id != entry.id {      // never itself
                let distance = embedding.distance(between: entry.body, and: other.body)
                guard distance.isFinite, distance < Double.greatestFiniteMagnitude else { continue }
                if best == nil || distance < best!.distance {
                    best = (other.id, other.title, distance)
                }
            }

            if let best {
                results[entry.id] = .match(id: best.id, title: best.title, distance: best.distance)
            } else {
                results[entry.id] = .unavailable
            }
        }
        return results
    }
}
