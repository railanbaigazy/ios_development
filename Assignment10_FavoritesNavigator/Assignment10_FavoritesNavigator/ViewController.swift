import UIKit

final class ViewController: UIViewController, UITableViewDataSource {

    @IBOutlet weak var tableView: UITableView!

    private let cellIdentifier = "FavoriteCell"
    private let detailSegueIdentifier = "showDetail"
    private let items = FavoritesLibrary.items

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if let selectedIndexPath = tableView.indexPathForSelectedRow {
            tableView.deselectRow(at: selectedIndexPath, animated: animated)
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == detailSegueIdentifier,
              let detailViewController = segue.destination as? DetailViewController,
              let selectedIndexPath = tableView.indexPathForSelectedRow else {
            return
        }
        
        detailViewController.item = items[selectedIndexPath.row]
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int)
        -> Int
    {
        items.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath)
        -> UITableViewCell
    {
        guard
            let cell = tableView.dequeueReusableCell(
                withIdentifier: cellIdentifier,
                for: indexPath
            ) as? FavoriteCell
        else {
            fatalError(
                "Prototype cell \"\(cellIdentifier)\" must have its class set to FavoriteCell"
            )
        }

        cell.configure(with: items[indexPath.row])
        return cell
    }
}
