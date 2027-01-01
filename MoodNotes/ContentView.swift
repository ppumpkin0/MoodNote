//
//  ContentView.swift
//  Davis_Aniyah_A4
//
//  Created by Aniyah on 11/12/26.
//

import SwiftUI

struct HomeView: View {
    @Environment(JournalViewModel.self) private var viewModel
    @State private var showingAddEntry = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                Button("Analyze All") {
                    Task { await viewModel.analyzeAll() }
                }
                .buttonStyle(.borderedProminent)
                .disabled(viewModel.isAnalyzing)

                if viewModel.isAnalyzing {
                    VStack(spacing: 8) {
                        ProgressView()
                        Text("Analyzing journal entries")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }

                List {
                    ForEach(viewModel.entries) { entry in
                        NavigationLink(value: entry.id) {
                            EntryRow(entry: entry)
                        }
                    }
                    .onDelete { viewModel.removeEntries(at: $0) }
                }
            }
            .navigationTitle("MoodNotes")
            .navigationDestination(for: UUID.self) { id in
                EntryDetailView(entryID: id)
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddEntry = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("Add Entry")
                }
            }
            .sheet(isPresented: $showingAddEntry) {
                AddEntryView()
            }
        }
    }
}

private struct EntryRow: View {
    let entry: JournalEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(entry.title).font(.headline)
            Text(entry.dateText)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(entry.preview)
                .font(.subheadline)
            Text(entry.statusText)
                .font(.caption)
                .foregroundStyle(entry.isAnalyzed ? Color.green : Color.orange)
        }
        .padding(.vertical, 2)
    }
}
