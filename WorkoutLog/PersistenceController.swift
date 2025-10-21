//
//  PersistenceController.swift
//  WorkoutLog
//
//  Created by gary ezzo on 10/12/25.
//

import CoreData

struct PersistenceController {
    static let shared = PersistenceController()

    // The container holds the Core Data stack
    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "Model") // must match your .xcdatamodeld file name

        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }

        container.loadPersistentStores { _, error in
            if let error = error as NSError? {
                fatalError("Unresolved Core Data error \(error), \(error.userInfo)")
            }
        }

        container.viewContext.automaticallyMergesChangesFromParent = true
    }
}

