//
//  ContentView.swift
//  Habitrack
//
//  Created by Monkey on 11/4/25.
//

import SwiftUI

@Observable
class Habits: Codable {
    var items: [Habit] = []
}

struct ContentView: View {
    @State private var habits = Habits()
    @State private var showingAddHabit = false
    @State private var editMode: EditMode = .inactive

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                Color(.systemGray5)
                    .ignoresSafeArea()
                List {
                    ForEach(habits.items) { habit in
                        HabitOverview(habit: habit)
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                            .listRowInsets(EdgeInsets(top: 4, leading: 20, bottom: 4, trailing: 20))
                    }
                    .onDelete(perform: removeHabit)
                }
                .listStyle(.plain)

                Button {
                    showingAddHabit.toggle()
                } label: {
                    Image(systemName: "plus")
                        .resizable()
                        .frame(width: 24, height: 24)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                        .padding()
                        .background(.blue)
                        .clipShape(Circle())
                        .shadow(radius: 4, x: 0, y: 2)
                }
                .padding()
            }
            .environment(\.editMode, $editMode)
            .navigationTitle("Track Your Habit")
            .navigationDestination(for: Habit.self) { habit in
                HabitView(habit: habit, habits: habits)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        if editMode == .active {
                            editMode = .inactive
                        } else {
                            editMode = .active
                        }

                    } label: {
                        if editMode.isEditing == true {
                            HStack {
                                Image(systemName: "checkmark")
                                Text("Done")
                            }
                        } else {
                            HStack {
                                Image(systemName: "pencil")
                                Text("Edit")
                            }
                        }
                    }
                }
            }
        }
        .onAppear {
            loadHabits()
        }
        .sheet(isPresented: $showingAddHabit) {
            NewHabitView(habits: habits)
        }
    }

    func loadHabits() {
        if let data = UserDefaults.standard.data(forKey: "UserData") {
            let decoder = JSONDecoder()
            if let decodedHabits = try? decoder.decode(Habits.self, from: data) {
                habits = decodedHabits
            }
        }
    }

    func removeHabit(at offsets: IndexSet) {
        habits.items.remove(atOffsets: offsets)
        let encoder = JSONEncoder()
        if let data = try? encoder.encode(habits) {
            UserDefaults.standard.set(data, forKey: "UserData")
        }
    }
}

#Preview {
    ContentView()
}
