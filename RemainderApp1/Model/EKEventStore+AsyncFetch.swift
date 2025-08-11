//
//  EKEventStore+AsyncFetch.swift
//  RemainderApp1
//
//  Created by Balasundar D on 04/07/25.
//

import Foundation
import EventKit

extension EKEventStore {
    func reminders(matching predicate: NSPredicate) async throws -> [EKReminder] {
           try await withCheckedThrowingContinuation { continuation in
               fetchReminders(matching: predicate) { reminders in
                   if let reminders {
                       continuation.resume(returning: reminders)
                   } else {
                       continuation.resume(throwing: TodayError.failedReadingRemainder)
                   }
               }
           }
       }
}
