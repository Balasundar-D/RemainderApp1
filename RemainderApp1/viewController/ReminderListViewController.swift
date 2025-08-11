//
//  ViewController.swift
//  RemainderApp1
//
//  Created by Balasundar D on 25/06/25.
//

import UIKit

class ReminderListViewController: UICollectionViewController {
    
    
    var dataSource: DataSource?
    var reminders: [Remainder] = []
    
    
    
    override func viewDidLoad()
    {
        print("entered")
        
        super.viewDidLoad()
        collectionView.backgroundColor = .white
        
        let layout = listLayout()
        collectionView.collectionViewLayout = layout
        
        //@escaping closure
        let cellRegistration = UICollectionView.CellRegistration(handler: cellRegistrationHandler)
        
        
        dataSource = DataSource(collectionView: collectionView)
        {
            (collectionView: UICollectionView, indexPath: IndexPath, itemIdentifier: Remainder.ID) in
            
            return collectionView.dequeueConfiguredReusableCell(using: cellRegistration, for: indexPath, item: itemIdentifier)
        }
        print("data source:",dataSource ?? "default value")
        
        let addButton = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(didPressAddButton(_:)))
        addButton.accessibilityLabel = NSLocalizedString("Add reminder", comment: "Add button accessibility label")
        navigationItem.rightBarButtonItem = addButton
        //navigationItem.style = .navigator
        
        updateSnapshot()
        
        collectionView.dataSource = dataSource
        
        prepareReminderStore()
        
    }
    
    override func collectionView(_ collectionView: UICollectionView, shouldSelectItemAt indexPath: IndexPath) -> Bool {
        let id = reminders[indexPath.item].id
        
        pushDetailViewForReminder(withId: id)
        return false
        
    }
    
    func pushDetailViewForReminder(withId id: Remainder.ID)
    {
        let reminder = reminder(withId: id)
        let viewController = ReminderViewController(remainder: reminder) { [weak self] reminder in
            
            self?.updateReminder(reminder)
            self?.updateSnapshot(reloading: [reminder.id])

        }
        navigationController?.pushViewController(viewController, animated: true)
    }
    
    func showError(_ error: Error)
    {
        let alertTitle = NSLocalizedString("Error", comment: "Error alert title")
        let alert = UIAlertController(
            title: alertTitle, message: error.localizedDescription, preferredStyle: .alert)
        let actionTitle = NSLocalizedString("OK", comment: "Alert OK button title")
        alert.addAction(
            UIAlertAction(
                title: actionTitle, style: .default,
                handler: { [weak self] _ in
                    self?.dismiss(animated: true)
                }))
        present(alert, animated: true, completion: nil)
    }
    
    private func listLayout() -> UICollectionViewCompositionalLayout {
        
        var listConfiguration = UICollectionLayoutListConfiguration(appearance: .sidebar)
        listConfiguration.showsSeparators = false
        listConfiguration.backgroundColor = .clear
        
        listConfiguration.leadingSwipeActionsConfigurationProvider = makeTrailingActions
        listConfiguration.trailingSwipeActionsConfigurationProvider = makeLeadingActions
        return UICollectionViewCompositionalLayout.list(using: listConfiguration)
        
    }
    
    private func makeTrailingActions(for indexPath: IndexPath?) -> UISwipeActionsConfiguration? {
        guard let indexPath, let id = dataSource?.itemIdentifier(for: indexPath) else {
            return nil
        }
        print(indexPath)
        let deleteActionTitle = NSLocalizedString("Delete", comment: "Delete action title")
        let deleteAction = UIContextualAction(style: .destructive, title: deleteActionTitle) {
            
            [weak self] _, _, completion in
            self?.deleteReminder(withId: id)
            self?.updateSnapshot()
            completion(false)
            
        }
        return UISwipeActionsConfiguration(actions: [deleteAction])
    }
    
    private func makeLeadingActions(for indexPath: IndexPath?) -> UISwipeActionsConfiguration? {
        guard let indexPath, let id = dataSource?.itemIdentifier(for: indexPath) else {
            return nil
        }
        print(indexPath)
        let deleteActionTitle = NSLocalizedString("Delete", comment: "Delete action title")
        let deleteAction = UIContextualAction(style: .destructive, title: deleteActionTitle) {
            
            [weak self] _, _, completion in
            self?.deleteReminder(withId: id)
            self?.updateSnapshot()
            completion(false)
            
        }
        return UISwipeActionsConfiguration(actions: [deleteAction])
    }
    
}



