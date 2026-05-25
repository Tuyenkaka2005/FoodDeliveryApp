import Foundation

enum OrderStatus: String, CaseIterable {
    case confirmed  = "Đã xác nhận"
    case preparing  = "Đang chuẩn bị"
    case picked     = "Shipper lấy hàng"
    case delivering = "Đang giao"
    case delivered  = "Đã giao"

    var icon: String {
        switch self {
        case .confirmed:  return "checkmark.circle.fill"
        case .preparing:  return "flame.fill"
        case .picked:     return "bicycle"
        case .delivering: return "paperplane.fill"
        case .delivered:  return "house.fill"
        }
    }
}

struct Order: Identifiable {

    let id = UUID()
    let items: [CartItem]
    let address: String
    let totalPrice: Double
    let restaurantName: String
    var status: OrderStatus = .confirmed
    let createdAt = Date()

    var formattedTotal: String {
        String(format: "$%.2f", totalPrice)
    }
}
