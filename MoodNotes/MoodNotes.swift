//
//  Davis_Aniyah_A4App.swift
//  Davis_Aniyah_A4
//
//  Created by Aniyah on 11/12/26.
//

import SwiftUI

@main
struct MoodNotes: App {
    @State private var viewModel = JournalViewModel()

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(viewModel)
        }
    }
}
