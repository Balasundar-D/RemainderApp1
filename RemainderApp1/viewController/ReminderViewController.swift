
import UIKit

class ReminderViewController : UICollectionViewController{
    
    var remainder: Remainder {
        didSet {
            onChange(remainder)
        }
    }
    var workingRemainder : Remainder
    var onChange: (Remainder) -> Void
    private typealias DataSource = UICollectionViewDiffableDataSource<Section, Row>
    private typealias Snapshot = NSDiffableDataSourceSnapshot<Section, Row>
    var isAddingNewReminder = false
    private var dataSource: DataSource?
    init(remainder: Remainder, onChange: @escaping (Remainder) -> Void)
    {
        self.onChange = onChange
        self.remainder = remainder
        self.workingRemainder = remainder
        
        var listConfiguration = UICollectionLayoutListConfiguration(appearance: .insetGrouped)
        listConfiguration.showsSeparators = false
        listConfiguration.headerMode = .firstItemInSection
        let listLayout = UICollectionViewCompositionalLayout.list(using: listConfiguration)
        super.init(collectionViewLayout: listLayout)
    }
    
    required init?(coder: NSCoder)
    {
        fatalError("Always initialize ReminderViewController using init(reminder:)")
    }
    
    override func viewDidLoad()
    {
        super.viewDidLoad()
        let cellRegistration = UICollectionView.CellRegistration(handler: cellRegistrationHandler)
        dataSource = DataSource(collectionView: collectionView) {
            (collectionView: UICollectionView, indexPath: IndexPath, itemIdentifier: Row) in
            return collectionView.dequeueConfiguredReusableCell(using: cellRegistration, for: indexPath, item: itemIdentifier)
        }
        navigationItem.rightBarButtonItem = editButtonItem
        navigationItem.style = .navigator
        navigationItem.title = NSLocalizedString("Remainder", comment: "Remainder view controller title")
        
        updateSnapshot()
    }
    override func setEditing(_ editing: Bool, animated: Bool) {
        super.setEditing(editing, animated: animated)
        if editing {
            prepareForEditing()
        } else {
            if isAddingNewReminder {
                onChange(workingRemainder)
            } else {
                prepareForViewing()
            }
        }
    }
    
    func cellRegistrationHandler(cell: UICollectionViewListCell, indexPath: IndexPath, row: Row)
    {
        let section = section(for: indexPath)
        switch (section, row)
        {
        case (_, .header(let title)):
            cell.contentConfiguration = headerConfiguration(for: cell, with: title)
        case (.view, _):
            cell.contentConfiguration = defaultConfiguration(for: cell, at: row)
        case (.title, .editableText(let title)):
            cell.contentConfiguration = titleConfiguration(for: cell, with: title)
        case (.date, .editableDate(let date)):
            cell.contentConfiguration = dateConfiguration(for: cell, with: date)
        case (.description, .editableText(let description)):
            cell.contentConfiguration = notesConfiguration(for: cell, with: description)
        default:
            
            fatalError("Unexpected combination of section and row.")
        }
        cell.tintColor = .todayPrimaryTint
    }
    
    private func updateSnapshotForEditing() {
        
        var snapshot = Snapshot()
        snapshot.appendSections([.title, .date, .description])
        snapshot.appendItems([.header(Section.title.name), .editableText(remainder.title)], toSection: .title)
        snapshot.appendItems([.header(Section.date.name), .editableDate(remainder.dueDate)], toSection: .date)
        snapshot.appendItems([.header(Section.description.name), .editableText(remainder.description ?? "")], toSection: .description)
        dataSource?.apply(snapshot)
    }
    
    @objc func didCancelEdit()
    {
        workingRemainder = remainder
        setEditing(false, animated: true)
    }
    
    private func prepareForEditing()
    {
        navigationItem.leftBarButtonItem = UIBarButtonItem(
        barButtonSystemItem: .cancel, target: self, action: #selector(didCancelEdit))
        updateSnapshotForEditing()
    }
    
    private func prepareForViewing(){
        
        navigationItem.leftBarButtonItem = nil
        if workingRemainder != remainder
        {
            remainder = workingRemainder
        }
        updateSnapshot()
    }
    
    private func updateSnapshot()
    {
        var snapshot = Snapshot()
        
        snapshot.appendSections([.view])
        snapshot.appendItems([Row.header(""), Row.title, Row.date, Row.time, Row.description], toSection: .view)
        dataSource?.apply(snapshot)
    }
    
    private func section(for indexPath: IndexPath) -> Section {
        let sectionNumber = isEditing ? indexPath.section + 1 : indexPath.section
        guard let section = Section(rawValue: sectionNumber) else {
            fatalError("Unable to find matching section")
        }
        return section
    }
    
    
}
