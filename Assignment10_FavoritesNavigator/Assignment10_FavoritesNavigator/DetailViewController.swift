import UIKit

final class DetailViewController: UIViewController {

    @IBOutlet weak var itemImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!

    @IBOutlet weak var ratingStackView: UIStackView!
    @IBOutlet weak var detailsLabel: UILabel!

    var item: FavoriteItem?

    override func viewDidLoad() {
        super.viewDidLoad()

        guard let item else {
            assertionFailure("DetailViewController was shown without an item")
            return
        }

        title = item.title
        itemImageView.image =
            UIImage(named: item.imageName) ?? UIImage(systemName: "photo")
        titleLabel.text = item.title
        subtitleLabel.text = item.subtitle
        detailsLabel.text = item.details

        let rating = min(max(item.rating, 0), 5)
        let stars = ratingStackView.arrangedSubviews.compactMap {
            $0 as? UIImageView
        }

        for (index, star) in stars.enumerated() {
            star.image = UIImage(
                systemName: index < rating ? "star.fill" : "star"
            )
        }
    }
}
