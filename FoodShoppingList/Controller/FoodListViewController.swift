
import UIKit

class FoodListViewController: UITableViewController {

    var foodItems: [FoodItem] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "My Food List"

        tableView.register(
            FoodItemCell.self,
            forCellReuseIdentifier: "FoodCell"
        )

        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(addFood)
        )
    }

    override func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        return foodItems.count
    }

    override func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "FoodCell",
            for: indexPath
        ) as! FoodItemCell

        cell.configure(with: foodItems[indexPath.row])
        return cell
    }

    override func tableView(
        _ tableView: UITableView,
        commit editingStyle: UITableViewCell.EditingStyle,
        forRowAt indexPath: IndexPath
    ) {
        if editingStyle == .delete {
            foodItems.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }

    @objc func addFood() {
        let alert = UIAlertController(
            title: "Add Food",
            message: "Enter food designation",
            preferredStyle: .alert
        )

        alert.addTextField {
            $0.placeholder = "e.g. Apples"
        }

        alert.addTextField {
            $0.placeholder = "Quantity"
            $0.keyboardType = .numberPad
        }
        
        alert.addTextField {
            $0.placeholder = "best before, e.g: 12-12-2026"
            $0.keyboardType = .numberPad
        }

        alert.addAction(UIAlertAction(
            title: "Cancel", style: .cancel
        ))

        alert.addAction(UIAlertAction(
            title: "Add", style: .default
        ) { [weak self] _ in

            guard let self = self,
                  let name = alert.textFields?[0].text,
                  !name.isEmpty,
                  let quantityText = alert.textFields?[1].text,
                  let quantity = Int(quantityText),
                  let dateText = alert.textFields?[2].text,
                  !dateText.isEmpty
            else {
                return
            }

            let formatter = DateFormatter()
            formatter.dateFormat = "dd-MM-yyyy"

            guard let date = formatter.date(from: dateText) else {
                return
            }

            let item = FoodItem(
                designation: name,
                image: UIImage(named: name+"_img.jpg"),
                quantity: quantity,
                bestBeforeDate: date
            )

            self.foodItems.append(item)
            self.tableView.reloadData()
        })

        present(alert, animated: true)
    }
}
