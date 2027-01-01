//
//  EntryView.swift
//  Davis_Aniyah_A4
//
//  Created by Aniyah on 11/15/26.
//

import SwiftUI

struct EntryDetailView: View {
    @Environment(JournalViewModel.self) private var viewModel
    let entryID: UUID

    var body: some View {
        if let entry = viewModel.entry(withID: entryID) {
            List {
                Section("Entry") {
                    LabeledContent("Title", value: entry.title)
                    Text(entry.body)
                    LabeledContent("Date Created", value: entry.dateText)
                }

                Section("Analysis") {
                    if entry.isAnalyzed {
                        LabeledContent("Language", value: entry.languageText)
                        LabeledContent("Sentiment Score", value: entry.sentimentScoreText)
                        LabeledContent("Sentiment Label", value: entry.sentimentLabel)
                        similarityRows(for: entry)
                    } else {
                        Text("This entry has not been analyzed")
                            .foregroundStyle(.secondary)
                    }
                }

                Section {
                    Button("Analyze Entry") {
                        Task { await viewModel.analyzeEntry(id: entryID) }
                    }
                    .disabled(viewModel.isAnalyzing)

                    if viewModel.isAnalyzing {
                        HStack(spacing: 8) {
                            ProgressView()
                            Text("Analyzing journal entries")
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .navigationTitle(entry.title)
            .navigationBarTitleDisplayMode(.inline)
        } else {
            ContentUnavailableView("Entry not found", systemImage: "doc.questionmark")
        }
    }

    @ViewBuilder
    private func similarityRows(for entry: JournalEntry) -> some View {
        switch entry.similarity {
        case .match(_, let title, let distance):
            LabeledContent("Most Similar Entry", value: title)
            LabeledContent("Similarity Distance", value: String(format: "%.3f", distance))
        case .unavailable:
            LabeledContent("Most Similar Entry", value: JournalEntry.unavailableText)
            LabeledContent("Similarity Distance", value: JournalEntry.unavailableText)
        case .notComputed:
            LabeledContent("Most Similar Entry", value: "Run analysis to update")
            LabeledContent("Similarity Distance", value: "Run analysis to update")
        }
    }
}
