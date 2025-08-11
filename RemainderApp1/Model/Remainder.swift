//
//  Remainder.swift
//  RemainderApp1
//
//  Created by Balasundar D on 25/06/25.
//

import Foundation

struct Remainder : Identifiable,Equatable{
    var id: String = UUID().uuidString
    var title: String;
    var dueDate: Date;
    
    var description: String? = nil;
    var isCompleted: Bool = false;
    
}

extension [Remainder] {
    func indexOfReminder(withId id: Remainder.ID) -> Self.Index {
        
        guard let index = firstIndex(where: { $0.id == id }) else {
            print("inside else","\n")
            fatalError()
        }
        
        return index
    }
}

#if DEBUG
extension Remainder{
    static var sampleData = [
        Remainder(
            title: "Doctor appointments", dueDate: Calendar.current.date(byAdding: .day, value: 5, to: Date())!),
        Remainder(
                title: "Code review", dueDate: Date().addingTimeInterval(14000.0),
                description: "Check tech specs in shared folder", isCompleted: true),
        Remainder(
                title: "Sample", dueDate: Date().addingTimeInterval(14000.0),
                description: "sample task", isCompleted: true),
        Remainder(
            title: "Doctor appointments", dueDate: Calendar.current.date(byAdding: .day, value: 5, to: Date())!)
    ]
}
#endif
