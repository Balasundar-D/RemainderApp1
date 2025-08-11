//
//  ReminderStore.swift
//  RemainderApp1
//
//  Created by Balasundar D on 04/07/25.
//

import Foundation
import EventKit

final class ReminderStore
{
    static let shared = ReminderStore()
    private let ekStore = EKEventStore()
    
    var isAvailable: Bool {
        EKEventStore.authorizationStatus(for: .reminder) == .fullAccess
    }
    
    func requestAccess() async throws {
        let status = EKEventStore.authorizationStatus(for: .reminder)
        switch status {
        case .fullAccess:
            return
        case .restricted, .writeOnly:
            throw TodayError.accessRestricted
        case .notDetermined:
            let accessGranted = try await ekStore.requestFullAccessToReminders()
            guard accessGranted else {
                throw TodayError.accessDenied
            }
        case .denied:
            throw TodayError.accessDenied
        @unknown default:
            throw TodayError.unknown
        }
    }
    
    
    func readAll() async throws -> [Remainder] { // gets all the remainder from calender using eventKit
        guard isAvailable else {
            throw TodayError.accessDenied
        }
        
        
        let predicate = ekStore.predicateForReminders(in: nil)
        let ekReminders = try await ekStore.reminders(matching: predicate)
        let reminders: [Remainder] = try ekReminders.compactMap { ekReminder in
            do {
                return try Remainder(with: ekReminder)
            } catch TodayError.remainderHasNoDate {
                return nil
            }
        }
        
        return reminders
    }
    
    private func read(with id: Remainder.ID) throws -> EKReminder {       //returns calender with specific id as EKRemainder
           guard let ekReminder = ekStore.calendarItem(withIdentifier: id) as? EKReminder else {
               throw TodayError.failedReadingCalendarItem
           }
           return ekReminder
       }
    
    func remove(with id: Remainder.ID) throws {
        
            guard isAvailable else {
                throw TodayError.accessDenied
            }
            let ekReminder = try read(with: id)
            try ekStore.remove(ekReminder, commit: true)
        }
    @discardableResult
        func save(_ reminder: Remainder) throws -> Remainder.ID {
            guard isAvailable else {
                throw TodayError.accessDenied
            }
            let ekReminder: EKReminder
            do {
                ekReminder = try read(with: reminder.id)
            } catch {
                ekReminder = EKReminder(eventStore: ekStore)
            }
            ekReminder.update(using: reminder, in: ekStore)
            try ekStore.save(ekReminder, commit: true)
            return ekReminder.calendarItemIdentifier
        }
}

