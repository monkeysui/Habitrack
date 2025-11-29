//
//  HabitOverview.swift
//  Habitrack
//
//  Created by Monkey on 11/26/25.
//

import Foundation
import SwiftUI

struct HabitOverview: View {
    var habit: Habit
    var body: some View {
        NavigationLink(value: habit) {
            HStack {
                Image(habit.icon)
                    .resizable()
                    .frame(width: 45, height: 45)
                Text("\(habit.title)")
                    .font(.title3)
                Spacer()
                VStack(alignment: .trailing) {
                    Text("\(habit.count)")
                    Text("Completed")
                        .font(.caption)
                }
            }
        }
        .padding(.vertical, 12)
        .padding(.horizontal)
        .background(habit.themeColor)
        .clipShape(RoundedRectangle(cornerRadius: 30))
        .overlay {
            RoundedRectangle(cornerRadius: 30)
                .strokeBorder(Color(.systemGray6), lineWidth: 1)
        }
    }
}

#Preview {
    let habit = Habit(title: "A smile every day", description: "1")
    return HabitOverview(habit: habit)
}
