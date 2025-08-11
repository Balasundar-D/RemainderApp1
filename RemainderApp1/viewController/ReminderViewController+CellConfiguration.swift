//
//  ReminderViewController+CellConfiguration.swift
//  RemainderApp1
//
//  Created by Balasundar D on 02/07/25.
//

import UIKit

extension ReminderViewController{
    func defaultConfiguration(for cell: UICollectionViewListCell, at row: Row) -> UIListContentConfiguration
    {
        var contentConfiguration = cell.defaultContentConfiguration()
        contentConfiguration.text = text(for: row)
        contentConfiguration.textProperties.font = UIFont.preferredFont(forTextStyle: row.textStyle)
        contentConfiguration.image = row.image
        return contentConfiguration
    }
    
    func headerConfiguration(for cell:UICollectionViewListCell, with title: String)-> UIListContentConfiguration
    {
        
        var contentConfiguration = cell.defaultContentConfiguration()
        contentConfiguration.text = title
        return contentConfiguration
    }
    
    func titleConfiguration(for cell: UICollectionViewListCell, with title: String?) -> TextFieldContentView.Configuration
    {
        var contentConfiguration = cell.textFieldConfiguration()
        contentConfiguration.onChange = { [weak self] title in
            self?.workingRemainder.title = title
        }
        contentConfiguration.text = title
        return contentConfiguration
    }
    func dateConfiguration(for cell: UICollectionViewListCell, with date: Date) -> DatePickerContentView.Configuration
    {
        
        var contentConfiguration = cell.datePickerConfiguration()
    
        contentConfiguration.onChange = { [weak self] dueDate in
            self?.workingRemainder.dueDate = dueDate
        }
        contentConfiguration.date = date
        return contentConfiguration
        
    }
    
    
    func notesConfiguration(for cell: UICollectionViewListCell, with notes: String?) -> TextViewContentView.Configuration
    {
        var contentConfiguration = cell.textViewConfiguration()
        contentConfiguration.onChange = { [weak self] description in
            self?.workingRemainder.description = description
        }
        contentConfiguration.text = notes
        return contentConfiguration
    }
    func text(for row: Row) -> String? {
        
        switch row {
        case .date: return remainder.dueDate.dayText
        case .description: return remainder.description
        case .time: return remainder.dueDate.formatted(date: .omitted, time: .shortened)
        case .title: return remainder.title
        default:  return nil
            
        }
        
    }
    
}
