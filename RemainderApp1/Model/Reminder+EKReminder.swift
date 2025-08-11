//
//  Reminder+EKReminder.swift
//  RemainderApp1
//
//  Created by Balasundar D on 04/07/25.
//

import EventKit
import Foundation


extension Remainder {
    init(with ekReminder: EKReminder) throws { 
        guard let dueDate = ekReminder.alarms?.first?.absoluteDate else {
            throw TodayError.remainderHasNoDate
        }
        id = ekReminder.calendarItemIdentifier
        title = ekReminder.title
        self.dueDate = dueDate
        description = ekReminder.notes
        isCompleted = ekReminder.isCompleted
    }
}
