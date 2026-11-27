import UIKit

final class HeroDetailViewController: UIViewController {

    @IBOutlet weak var heroImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var fullNameLabel: UILabel!
    @IBOutlet weak var alignmentLabel: UILabel!
    @IBOutlet weak var publisherLabel: UILabel!

    @IBOutlet weak var statsStackView: UIStackView!

    @IBOutlet weak var unitsControl: UISegmentedControl!
    @IBOutlet weak var heightLabel: UILabel!
    @IBOutlet weak var weightLabel: UILabel!
    @IBOutlet weak var raceLabel: UILabel!
    @IBOutlet weak var eyeColorLabel: UILabel!
    @IBOutlet weak var hairColorLabel: UILabel!

    @IBOutlet weak var placeOfBirthLabel: UILabel!
    @IBOutlet weak var occupationLabel: UILabel!

    var hero: Hero?

    private var hasAnimatedStats = false

    override func viewDidLoad() {
        super.viewDidLoad()
        guard let hero else {
            assertionFailure(
                "HeroDetailViewController was shown without a hero"
            )
            return
        }

        title = hero.name
        fillHeader(with: hero)
        fillStats(with: hero)
        updateMeasurements()
        raceLabel.text = hero.race
        eyeColorLabel.text = hero.eyeColor
        hairColorLabel.text = hero.hairColor
        placeOfBirthLabel.text = hero.placeOfBirth
        occupationLabel.text = hero.occupation
        loadImage(for: hero)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

        guard !hasAnimatedStats else { return }
        hasAnimatedStats = true
        animateStatBars()
    }

    @IBAction func unitsChanged(_ sender: UISegmentedControl) {
        updateMeasurements()
    }

    @IBAction func statsCardTapped(_ sender: UITapGestureRecognizer) {
        for row in statRows {
            row.bar.setProgress(0, animated: false)
            row.bar.layoutIfNeeded()
        }
        animateStatBars()
    }

    private func fillHeader(with hero: Hero) {
        nameLabel.text = hero.name
        fullNameLabel.text = hero.fullName
        publisherLabel.text = hero.publisher

        let alignment = hero.alignment
        let text = NSMutableAttributedString()
        if let symbol = UIImage(systemName: alignment.symbolName)?
            .withTintColor(alignment.color, renderingMode: .alwaysOriginal)
        {
            text.append(
                NSAttributedString(attachment: NSTextAttachment(image: symbol))
            )
            text.append(NSAttributedString(string: " "))
        }
        text.append(
            NSAttributedString(
                string: alignment.title,
                attributes: [.foregroundColor: alignment.color]
            )
        )
        alignmentLabel.attributedText = text
    }

    private func loadImage(for hero: Hero) {
        heroImageView.contentMode = .center
        heroImageView.tintColor = .tertiaryLabel
        heroImageView.image = UIImage(
            systemName: "person.crop.rectangle",
            withConfiguration: UIImage.SymbolConfiguration(pointSize: 56)
        )

        guard let url = hero.imageURL else { return }

        ImageLoader.shared.loadImage(from: url) { [weak self] image in
            guard let self, let image else { return }
            UIView.transition(
                with: self.heroImageView,
                duration: 0.3,
                options: .transitionCrossDissolve
            ) {
                self.heroImageView.contentMode = .scaleAspectFill
                self.heroImageView.image = image
            }
        }
    }

    private typealias StatRow = (
        name: UILabel, bar: UIProgressView, value: UILabel
    )

    private var statRows: [StatRow] {
        statsStackView.arrangedSubviews.compactMap { view -> StatRow? in
            guard let row = view as? UIStackView,
                row.arrangedSubviews.count == 3,
                let name = row.arrangedSubviews[0] as? UILabel,
                let bar = row.arrangedSubviews[1] as? UIProgressView,
                let value = row.arrangedSubviews[2] as? UILabel
            else {
                return nil  // e.g. the card's header label
            }
            return (name, bar, value)
        }
    }

    private func fillStats(with hero: Hero) {
        for (row, stat) in zip(statRows, hero.stats) {
            row.name.text = stat.name
            row.bar.setProgress(0, animated: false)
            if let value = stat.value {
                row.value.text = "\(value)"
                row.bar.progressTintColor = color(for: value)
            } else {
                row.value.text = Hero.unknownText
                row.bar.progressTintColor = .systemGray
            }
        }
    }

    private func animateStatBars() {
        guard let hero else { return }
        
        for (index, (row, stat)) in zip(statRows, hero.stats).enumerated() {
            let target = Float(min(max(stat.value ?? 0, 0), 100)) / 100

            UIView.animate(
                withDuration: 0.8,
                delay: Double(index) * 0.08,
                options: .curveEaseOut
            ) {

                row.bar.setProgress(target, animated: false)
                row.bar.layoutIfNeeded()
            }
        }
    }

    private func color(for value: Int) -> UIColor {
        switch value {
        case 70...: .systemGreen
        case 40..<70: .systemOrange
        default: .systemRed
        }
    }

    private func updateMeasurements() {
        guard let hero else { return }
        let units: UnitSystem =
            unitsControl.selectedSegmentIndex == 1 ? .imperial : .metric
        for (label, text) in [
            (heightLabel, hero.height(in: units)),
            (weightLabel, hero.weight(in: units)),
        ] {
            guard let label else { continue }
            UIView.transition(
                with: label,
                duration: 0.2,
                options: .transitionCrossDissolve
            ) {
                label.text = text
            }
        }
    }
}
