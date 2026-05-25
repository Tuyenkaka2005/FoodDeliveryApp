import Foundation

@MainActor
class CartViewModel: ObservableObject {

    // MARK: - Published
    @Published var items: [CartItem] = []
    @Published var placedOrder: Order? = nil

    // MARK: - Computed
    var totalPrice: Double {
        items.reduce(0) { $0 + $1.subtotal }
    }

    var totalItemCount: Int {
        items.reduce(0) { $0 + $1.quantity }
    }

    var formattedTotal: String {
        String(format: "$%.2f", totalPrice)
    }

    var isEmpty: Bool {
        items.isEmpty
    }

    // MARK: - Cart Operations
    func addToCart(food: Food) {
        if let index = items.firstIndex(where: { $0.food.id == food.id }) {
            items[index].quantity += 1
        } else {
            items.append(CartItem(food: food, quantity: 1))
        }
    }

    func removeFromCart(food: Food) {
        if let index = items.firstIndex(where: { $0.food.id == food.id }) {
            if items[index].quantity > 1 {
                items[index].quantity -= 1
            } else {
                items.remove(at: index)
            }
        }
    }

    func deleteItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }

    func quantity(for food: Food) -> Int {
        items.first(where: { $0.food.id == food.id })?.quantity ?? 0
    }

    func clearCart() {
        items.removeAll()
    }

    // MARK: - Checkout
    func placeOrder(address: String, restaurantName: String) {
        let order = Order(
            items: items,
            address: address,
            totalPrice: totalPrice,
            restaurantName: restaurantName
        )
        placedOrder = order
        clearCart()
    }
}
