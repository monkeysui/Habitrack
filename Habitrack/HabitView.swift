//
//  HabitView.swift
//  Habitrack
//
//  Created by Monkey on 11/4/25.
//

import Foundation
import SwiftUI

struct HabitView: View {
    @State var habit: Habit
    var habits: Habits

    var body: some View {
        ZStack {
            habit.themeColor
                .ignoresSafeArea()
            VStack(alignment: .center, spacing: 20) {
                ZStack(alignment: .bottom) {
                    Image("medal")
                        .resizable()
                        .frame(width: 300, height: 300)
                    Text("\(habit.count)")
                        .font(.system(size: 60,weight: .heavy,design: .rounded))
                        .foregroundStyle(.white)
                        .shadow(color:.black.opacity(0.3),radius: 2,x: 1,y: 1)
                        .padding(50)
                        .animation(.spring(response: 0.5,dampingFraction: 0.6),value: habit.count)
                }
                Spacer()
                Text("\(habit.title)")
                    .font(.system(size: 30,weight: .bold,design: .rounded))
                    .foregroundStyle(.primary)
                Rectangle()
                    .frame(height: 1)
                    .foregroundStyle(.gray.opacity(0.2))
                    .padding(.horizontal)
                Text("\(habit.description)")
                    .font(.title3)
                    .foregroundStyle(.secondary)
                Spacer()

                Button {
                    habitDone()
                } label: {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                            .resizable()
                            .foregroundStyle(.blue.opacity(0.8))
                            .scaledToFit()
                            .frame(width: 75)
                            .shadow(color:.black.opacity(0.3),radius: 2,x: 1,y: 1)
                    }
                }
                Text("\"\(Habit.motivationalQuotes.randomElement() ?? "Keep going!")\"")
                    .font(.title2)
                    .foregroundStyle(.secondary)
                Spacer()
            }
        }
    }

    func habitDone() {
        var newHabit = habit
        newHabit.habitPlus()
        if let idx = habits.items.firstIndex(of: habit) {
            habits.items[idx] = newHabit
        }
        habit = newHabit
        let encoder = JSONEncoder()
        if let data = try? encoder.encode(habits) {
            UserDefaults.standard.set(data, forKey: "UserData")
        }
    }
}

#Preview {
    var habit = Habit(title: "1", description: "I want to be more stronger")
    habit.count = 789
    let habits = Habits()
    return HabitView(habit: habit, habits: habits)
}
