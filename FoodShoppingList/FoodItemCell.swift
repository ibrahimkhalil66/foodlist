
import UIKit

class FoodItemCell: UITableViewCell {

    let foodImageView = UIImageView()
    let nameLabel = UILabel()
    let quantityLabel = UILabel()
    let dateLabel = UILabel()

    override init(style: UITableViewCell.CellStyle,
                  reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        foodImageView.contentMode = .scaleAspectFill
        foodImageView.clipsToBounds = true

        nameLabel.font = .boldSystemFont(ofSize: 17)
        quantityLabel.font = .systemFont(ofSize: 14)
        dateLabel.font = .systemFont(ofSize: 14)

        let stack = UIStackView(arrangedSubviews: [
            nameLabel, quantityLabel, dateLabel
        ])

        stack.axis = .vertical
        stack.spacing = 5

        let row = UIStackView(arrangedSubviews: [
            foodImageView, stack
        ])

        row.spacing = 12
        row.alignment = .center

        contentView.addSubview(row)
        row.translatesAutoresizingMaskIntoConstraints = false
        foodImageView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            row.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor, constant: 12),
            row.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor, constant: -12),
            row.topAnchor.constraint(
                equalTo: contentView.topAnchor, constant: 8),
            row.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor, constant: -8),
            foodImageView.widthAnchor.constraint(equalToConstant: 65),
            foodImageView.heightAnchor.constraint(equalToConstant: 65)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with item: FoodItem) {
        nameLabel.text = item.designation
        quantityLabel.text = "Quantity: \(item.quantity)"

        let formatter = DateFormatter()
        formatter.dateStyle = .medium

        dateLabel.text = "Best before: " +
            formatter.string(from: item.bestBeforeDate)

        foodImageView.image = item.image ?? UIImage(systemName: "carrot")
    }
}
