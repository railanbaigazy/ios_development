import UIKit

final class HeroListViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!

    private let cellIdentifier = "HeroCell"
    private let detailSegueIdentifier = "showHero"

    private let service = HeroService()
    private var heroes: [Hero] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        loadHeroes()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if let selectedIndexPath = tableView.indexPathForSelectedRow {
            tableView.deselectRow(at: selectedIndexPath, animated: animated)
        }
    }

    private func loadHeroes() {
        activityIndicator.startAnimating()

        service.fetchAllHeroes { result in
            DispatchQueue.main.async {
                self.handle(result)
            }
        }
    }

    private func handle(_ result: Result<[Hero], Error>) {
        activityIndicator.stopAnimating()

        switch result {
        case .success(let heroes):
            self.heroes = heroes
            tableView.reloadData()
        case .failure(let error):
            print("🛑 Loading heroes failed: \(error)")
            showLoadingError(error)
        }
    }

    private func showLoadingError(_ error: Error) {
        let alert = UIAlertController(
            title: "Couldn't load heroes",
            message: error.localizedDescription,
            preferredStyle: .alert
        )
        alert.addAction(
            UIAlertAction(title: "Retry", style: .default) { [weak self] _ in
                self?.loadHeroes()
            }
        )
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == detailSegueIdentifier,
            let detailViewController = segue.destination
                as? HeroDetailViewController,
            let selectedIndexPath = tableView.indexPathForSelectedRow
        else {
            return
        }
        detailViewController.hero = heroes[selectedIndexPath.row]
    }
}

extension HeroListViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int)
        -> Int
    {
        heroes.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath)
        -> UITableViewCell
    {
        guard
            let cell = tableView.dequeueReusableCell(
                withIdentifier: cellIdentifier,
                for: indexPath
            ) as? HeroCell
        else {
            fatalError(
                "Prototype cell \"\(cellIdentifier)\" must have its class set to HeroCell"
            )
        }
        cell.configure(with: heroes[indexPath.row])
        return cell
    }
}
