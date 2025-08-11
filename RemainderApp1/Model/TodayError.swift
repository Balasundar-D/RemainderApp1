//
//  TodayError.swift
//  RemainderApp1
//
//  Created by Balasundar D on 04/07/25.
//

import Foundation

enum TodayError : LocalizedError{
    
    case failedReadingRemainder
    case remainderHasNoDate
    case accessDenied
    case accessRestricted
    case failedReadingCalendarItem
    case unknown
    var errorDescription: String? {
            switch self {
            case .failedReadingRemainder:
                return NSLocalizedString(
                    "Failed to read reminders.", comment: "failed reading reminders error description")
            case .remainderHasNoDate:
                return NSLocalizedString("Remainder has no date", comment: "remindersn has no duedate error description")
            case .accessDenied:
                return NSLocalizedString("access denied", comment: "access denied error description")
           case .accessRestricted:
                return NSLocalizedString("access Restricted", comment: "access Restricted error description")
            case .unknown:
                return NSLocalizedString("Unknown error occurs", comment: "Unknown error description")
            case .failedReadingCalendarItem:
                return NSLocalizedString("failedReadingCalendarItem", comment: "failedReadingCalendarItem description")
            }
        
    
        }
}
