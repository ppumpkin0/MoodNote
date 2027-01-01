//
//  AddEntryView.swift
//  Davis_Aniyah_A4
//
//  Created by Aniyah on 11/15/26.
//

import SwiftUI

struct AddEntryView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(JournalViewModel.self) private var viewModel
    
    @State private var title = ""
    @State private var text = ""
    @State private var showingDuplicateAlert = false
    @FocusState private var focusedField: Field?
    
    private enum Field { case title, entry }
    
    private var trimmedTitle: String { title.trimmingCharacters(in: .whitespacesAndNewlines) }
    private var trimmedText: String { text.trimmingCharacters(in: .whitespacesAndNewlines) }
    
    private var isValid: Bool {
        (3...30).contains(trimmedTitle.count) && (20...500).contains(trimmedText.count)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Title", text: $title)
                        .focused($focusedField, equals: .title)
                } header: {
                    Text("Title")
                } footer: {
                    Text("\(trimmedTitle.count) characters (3–30)")
                }
                
                Section {
                    TextEditor(text: $text)
                        .frame(minHeight: 200)
                        .focused($focusedField, equals: .entry)
                } header: {
                    Text("Journal Entry")
                } footer: {
                    Text("\(trimmedText.count) characters (20–500)")
                }
                
                Section {
                    Button("Submit") { submit() }
                        .disabled(!isValid)
                }
            }
            .scrollDismissesKeyboard(.interactively)
            .navigationTitle("New Entry")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                    }
                    .accessibilityLabel("Close")
                }
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Done") { focusedField = nil }
                }
            }
            .alert("This title has already been added", isPresented: $showingDuplicateAlert) {
                Button("Cancel", role: .cancel) { }
            }
        }
    }
    
    private func submit() {
        focusedField = nil
        if viewModel.addEntry(title: title, body: text) {
            dismiss()
        } else {
            showingDuplicateAlert = true
        }
    }
}
