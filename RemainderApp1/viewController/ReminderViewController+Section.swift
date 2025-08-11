//
//  ReminderViewController+Section.swift
//  RemainderApp1
//
//  Created by Balasundar D on 01/07/25.
//

import Foundation

extension ReminderViewController{
    enum Section: Int,Hashable
    {
        case view
        case title
        case date
        case description
        
        var name:String{
            switch self {
            case .view: return ""
            case .title: return NSLocalizedString("Title", comment: "Title section name")
            case .date: return NSLocalizedString("Date", comment: " Date section name")
            case .description: return NSLocalizedString("Description", comment: "Description section name")
            }
        }
    }
}
