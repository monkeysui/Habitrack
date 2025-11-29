//
//  NewHabitView.swift
//  Habitrack
//
//  Created by Monkey on 11/5/25.
//

import Foundation
import SwiftUI

struct NewHabitView: View {
    var habits: Habits
    @State private var title = ""
    @State private var description = ""
    @State private var icon = "smile"
    @Environment(\.dismiss) var dismiss
    let layout = [
        GridItem(.adaptive(minimum: 100, maximum: 100)),
        GridItem(.adaptive(minimum: 100, maximum: 100))
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGray6)
                    .ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 20) {
                        CardView {
                            TextField("Name", text: $title)
                                .font(.headline)
                        }
                        CardView {
                            VStack {
                                Text("Icon")
                                    .font(.headline)
                                Image(icon)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 60, height: 60)
                            }
                            ScrollView(.horizontal, showsIndicators: false) {
                                LazyHGrid(rows: layout) {
                                    ForEach(0 ..< icons.count, id: \.self) { i in
                                        Button {
                                            icon = icons[i]
                                        } label: {
                                            Image(icons[i])
                                                .resizable()
                                                .frame(width: 45, height: 45)
                                                .scaledToFit()
                                                .frame(width: 60, height: 60)
                                                .background(Color.blue.opacity(0.1))
                                                .clipShape(Circle())
                                                .overlay {
                                                    Circle()
                                                        .strokeBorder(Color.gray.opacity(0.2), lineWidth: 1)
                                                        .overlay(alignment: .bottomTrailing) {
                                                            if icons[i] == icon {
                                                                Image(systemName: "checkmark.circle.fill")
                                                                    .resizable()
                                                                    .frame(width: 25, height: 25)
                                                                    .fontWeight(.bold)
                                                                    .background(.white)
                                                                    .clipShape(Circle())
                                                                    .transition(.scale.combined(with: .opacity))
                                                            }
                                                        }
                                                }
                                        }
                                    }
                                }
                            }
                        }

                        CardView {
                            Text("Description")
                            TextField("Why do you want to develop this habit?", text: $description)
                                .padding()
                                .background(Color(.systemGray6))
                                .clipShape(RoundedRectangle(cornerRadius: 15))
                        }
                    }
                }
                .padding()
            }

            .navigationTitle("New Habit")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let encoder = JSONEncoder()
                        let item = Habit(title: title, description: description, icon: icon)
                        habits.items.append(item)
                        if let data = try? encoder.encode(habits) {
                            UserDefaults.standard.set(data, forKey: "UserData")
                        }
                        dismiss()
                    }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .navigationBarBackButtonHidden()
        }
    }
}

#Preview {
    NewHabitView(habits: Habits())
}
