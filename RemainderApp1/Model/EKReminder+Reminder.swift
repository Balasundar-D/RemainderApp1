//
//  EKReminder+Reminder.swift
//  RemainderApp1
//
//  Created by Balasundar D on 08/07/25.
//
import Foundation
import UIKit
import EventKit
extension EKReminder{
    
    func update(using reminder: Remainder, in store: EKEventStore) {
            title = reminder.title
            notes = reminder.description
            isCompleted = reminder.isCompleted
            calendar = store.defaultCalendarForNewReminders()
            alarms?.forEach { alarm in
                guard let absoluteDate = alarm.absoluteDate else { return }
                let comparison = Locale.current.calendar.compare(
                    reminder.dueDate, to: absoluteDate, toGranularity: .minute)
                if comparison != .orderedSame {
                    removeAlarm(alarm)
                }
            }
            if !hasAlarms {
                addAlarm(EKAlarm(absoluteDate: reminder.dueDate))
            }
        }
}
