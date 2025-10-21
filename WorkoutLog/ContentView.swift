//
//  ContentView.swift
//  WorkoutLog
//
//  Created by gary ezzo on 10/12/25.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \WorkoutLogEntry.text, ascending: true)]
    ) private var savedInputs: FetchedResults<WorkoutLogEntry>
    @State private var workoutLogEntry: String = ""
    
    var body: some View {
        VStack {
            TextField("Type here...", text: $workoutLogEntry)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            
            Button("Save") {
                let newEntry = WorkoutLogEntry(context: viewContext)
                newEntry.text = workoutLogEntry
                try? viewContext.save()
                workoutLogEntry = ""
            }
            .buttonStyle(.borderedProminent)
            
            List(savedInputs) { input in
                Text(input.text ?? "(no text)")
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
