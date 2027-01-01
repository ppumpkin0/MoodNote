//
//  Data.swift
//  Davis_Aniyah_A4
//
//  Created by Aniyah on 11/21/26.
//

import Foundation

enum SampleData {
    private static func daysAgo(_ days: Int) -> Date {
        Calendar.current.date(byAdding: .day, value: -days, to: .now) ?? .now
    }
//utilized  claude ai to generate prompts
    static var entries: [JournalEntry] {
        [
            JournalEntry(title: "A Great Start",
                         body: "I woke up early today and felt wonderful. The sun was shining, my coffee tasted amazing, and I felt ready to take on anything.",
                         date: daysAgo(1)),
            JournalEntry(title: "Rough Commute",
                         body: "The train was delayed again and I was stuck in a crowded car for an hour. I arrived at work tired, irritated, and in a terrible mood.",
                         date: daysAgo(2)),
            JournalEntry(title: "Study Session",
                         body: "I spent the afternoon at the library reviewing Swift concurrency. Task groups are confusing at first but starting to make sense.",
                         date: daysAgo(3)),
            JournalEntry(title: "Birthday Dinner",
                         body: "We celebrated my sister's birthday at her favorite restaurant. The food was delicious, everyone laughed, and it was a lovely evening.",
                         date: daysAgo(4)),
            JournalEntry(title: "Missing Home",
                         body: "I felt lonely tonight. Everyone I know seems far away, and the apartment was quiet. I miss my family and my old neighborhood.",
                         date: daysAgo(5)),
            JournalEntry(title: "Morning Run",
                         body: "I ran five kilometers along the harbor before breakfast. My legs were sore, but the fresh air made me feel strong and energized.",
                         date: daysAgo(6)),
            JournalEntry(title: "Exam Stress",
                         body: "I'm worried about the upcoming exam. There is so much material to cover and I'm afraid I will not be prepared in time.",
                         date: daysAgo(7)),
            JournalEntry(title: "Quiet Sunday",
                         body: "Nothing special happened today. I did laundry, cleaned the kitchen, and watched a documentary about trains in the evening.",
                         date: daysAgo(8)),
            JournalEntry(title: "Group Project",
                         body: "Our team finally finished the app prototype. Merging everyone's code was painful, but seeing it all work together was very rewarding.",
                         date: daysAgo(9)),
            JournalEntry(title: "Weekend Hike",
                         body: "We hiked through the forest and reached the summit just before sunset. The view was breathtaking and I felt completely at peace.",
                         date: daysAgo(10))
        ]
    }
}
