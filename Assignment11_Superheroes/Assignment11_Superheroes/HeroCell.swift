import UIKit

final class HeroCell: UITableViewCell {

    @IBOutlet weak var genderImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        genderImageView.layer.cornerRadius = 18
        genderImageView.clipsToBounds = true
        contentView.layer.cornerRadius = 12
        contentView.layer.cornerCurve = .continuous
        selectionStyle = .none
    }

    func configure(with hero: Hero) {
        nameLabel.text = hero.name

        let gender = hero.gender
        genderImageView.image =
            UIImage(systemName: gender.symbolName)
            ?? UIImage(systemName: "person.fill")
        genderImageView.tintColor = gender.color
        genderImageView.backgroundColor = gender.color.withAlphaComponent(0.15)
        genderImageView.accessibilityLabel = gender.accessibilityName
        genderImageView.isAccessibilityElement = true
    }

    override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)
        UIView.animate(
            withDuration: 0.35,
            delay: 0,
            usingSpringWithDamping: 0.6,
            initialSpringVelocity: 0,
            options: [.allowUserInteraction, .beginFromCurrentState]
        ) {
            self.contentView.transform =
                highlighted
                ? CGAffineTransform(scaleX: 0.96, y: 0.96) : .identity
            self.contentView.backgroundColor =
                highlighted ? .tertiarySystemFill : .clear
        }
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        contentView.transform = .identity
        contentView.backgroundColor = .clear
    }
}
