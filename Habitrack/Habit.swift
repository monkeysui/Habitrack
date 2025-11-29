//
//  Habit.swift
//  Habitrack
//
//  Created by Monkey on 11/4/25.
//

import Foundation
import SwiftUI

struct Habit: Codable, Identifiable, Hashable, Equatable {
    private(set) var id = UUID()
    let title: String
    let description: String
    var icon="smile"
    var count = 0
    private(set) var colorIndex = Int.random(in: 0 ..< colors.count)

    var themeColor: Color {
        Self.colors[self.colorIndex].opacity(0.15)
    }

    mutating func habitPlus() {
        self.count = self.count + 1
    }
}

extension Habit {
    static let colors: [Color] = [
        .mint, .teal, .cyan, .indigo, .purple, .pink, .orange, .yellow
    ]

    static let motivationalQuotes = [
        "One day at a time.",
        "Progress, not perfection.",
        "You got this!",
        "Keep going.",
        "Small steps, big changes.",
        "Stay consistent.",
        "Don’t stop until you’re proud.",
        "Focus on the goal.",
        "Believe in yourself.",
        "Make it happen.",
        "Your only limit is you.",
        "Do it for your future self.",
        "Every step counts.",
        "Hard work pays off.",
        "Today is a fresh start."
    ]
}
