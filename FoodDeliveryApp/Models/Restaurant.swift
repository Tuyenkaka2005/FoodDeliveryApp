import Foundation
import CoreLocation

struct Restaurant: Identifiable {

    let id = UUID()
    let name: String
    let image: String          // SF Symbol hoặc asset name
    let category: String
    let rating: Double
    let deliveryTime: String   // e.g. "20–30 phút"
    let deliveryFee: Double    // 0 = miễn phí
    let location: CLLocationCoordinate2D
    let foods: [Food]

    var isFreeDelivery: Bool {
        deliveryFee == 0
    }
}

// MARK: - Equatable support
extension Restaurant: Equatable {
    static func == (lhs: Restaurant, rhs: Restaurant) -> Bool {
        lhs.id == rhs.id
    }
}
