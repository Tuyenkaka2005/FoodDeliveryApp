import Foundation

struct Food: Identifiable {

    let id = UUID()
    let name: String
    let image: String          // SF Symbol hoặc asset name
    let price: Double
    let description: String
    let category: String

    var formattedPrice: String {
        String(format: "$%.2f", price)
    }
}

// MARK: - Equatable support
extension Food: Equatable {
    static func == (lhs: Food, rhs: Food) -> Bool {
        lhs.id == rhs.id
    }
}
