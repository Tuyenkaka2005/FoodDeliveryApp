import Foundation

struct CartItem: Identifiable {

    let id = UUID()
    let food: Food
    var quantity: Int

    var subtotal: Double {
        food.price * Double(quantity)
    }

    var formattedSubtotal: String {
        String(format: "$%.2f", subtotal)
    }
}
