//
//  ReminderListViewController+Actions.swift
//  RemainderApp1
//


import UIKit

extension ReminderListViewController
{
    @objc func didPressDoneButton(_ sender: ReminderDoneButton) {
        
        guard let id = sender.id else { return }
        completeReminder(withId: id)
    }
    @objc func didPressAddButton(_ sender: UIBarButtonItem) {
        
        let remainder = Remainder(title: " ", dueDate: Date.now)
        let viewController = ReminderViewController(remainder: remainder) { [weak self] remainder in
            self?.addReminder(remainder)
            self?.updateSnapshot()
            self?.dismiss(animated: true)
        }
        viewController.isAddingNewReminder = true
        viewController.setEditing(true, animated: false)
        viewController.navigationItem.leftBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .cancel, target: self, action: #selector(didCancelAdd(_:)))
        viewController.navigationItem.title = NSLocalizedString(
            "Add Reminder", comment: "Add Reminder view controller title")
        let navigationController = UINavigationController(rootViewController: viewController)
        present(navigationController, animated: true)
    }
    
    
    @objc func didCancelAdd(_ sender: UIBarButtonItem) {
        dismiss(animated: true)
    }
    
    @objc func eventStoreChanged(_ notification: NSNotification) {
        reminderStoreChanged()
    }
    
}
