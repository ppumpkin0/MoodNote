MoodNotes

An AI-powered journal app built with SwiftUI and Apple’s Natural Language framework. Write journal entries, then analyze them to find their language, sentiment and similarity to your other entries.

Features
Journal list: a home screen that comes preloaded with 10 sample entries
Add entries: create a new entry from a sheet, with an alert if the title is already taken
Entry details: open an entry to read it and see its analysis
Analysis: analyze a single entry (Analyze Entry) or the whole journal (Analyze All)
Delete: swipe an entry to remove it
Analysis
Result	What it tells you	Natural Language API
Language	The entry’s dominant language	NLLanguageRecognizer
Sentiment	A score from -1.0 (negative) to 1.0 (positive)	NLTagger with .sentimentScore
Similarity	Which other entries are closest in meaning	NLEmbedding sentence embeddings

Support for sentiment and sentence embeddings varies by language, so some entries may not get every result.

Architecture

The app follows MVVM:

Model: journal entries and their analysis results
View: the SwiftUI list, add-entry sheet and details screen
ViewModel: holds app state, handles adding and deleting, and runs analysis
Concurrency

Analysis uses Swift Concurrency, with a TaskGroup for analyzing entries concurrently. The app does not use DispatchQueue.

Getting Started
Clone or download the project.
Open the .xcodeproj file in Xcode.
Select an iOS simulator or device.
Press ⌘R to build and run.

There are no packages to install.

Constraints and Limitations
No third-party libraries
No database or Core Data, so entries are kept in memory and changes are lost when the app closes
