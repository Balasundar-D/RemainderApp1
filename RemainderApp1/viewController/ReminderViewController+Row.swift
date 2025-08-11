//
//  ReminderViewController+Row.swift
//  RemainderApp1
//
//  Created by Balasundar D on 30/06/25.
//

import UIKit

extension ReminderViewController{
    enum Row: Hashable {
        case header(String)
        case title
        case date
        case time
        case description
        case editableText(String)
        case editableDate(Date)
        
        var imageName: String? {
            
            switch self{
            case .time: return "clock"
            case .date: return "calendar.circle"
            case .description: return "square.and.pencil"
            default: return nil
            }
        }
        
        var image: UIImage? {
            guard let imageName else { return nil}
            let configuration = UIImage.SymbolConfiguration(textStyle: .headline)
            return UIImage(systemName: imageName, withConfiguration: configuration)
        }
        
        var textStyle: UIFont.TextStyle {
            switch self {
            case .title: return .headline
            default: return .subheadline
            }
        }
    }
}

