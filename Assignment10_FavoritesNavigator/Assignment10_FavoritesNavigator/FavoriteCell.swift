import UIKit

final class FavoriteCell: UITableViewCell {

    @IBOutlet weak var itemImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!

    func configure(with item: FavoriteItem) {
        itemImageView.image =
            UIImage(named: item.imageName) ?? UIImage(systemName: "photo")
        titleLabel.text = item.title
    }
}
