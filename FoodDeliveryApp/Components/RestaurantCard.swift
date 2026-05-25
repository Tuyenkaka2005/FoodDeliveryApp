import SwiftUI

struct RestaurantCard: View {

    let restaurant: Restaurant
    let isFavorite: Bool
    let onFavorite: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            // Hero image
            ZStack(alignment: .topTrailing) {
                Rectangle()
                    .fill(Color.orange.opacity(0.12))
                    .frame(height: 160)
                    .overlay(
                        Image(systemName: restaurant.image)
                            .font(.system(size: 56))
                            .foregroundStyle(.orange.opacity(0.5))
                    )

                // Favorite button
                Button(action: onFavorite) {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .foregroundStyle(isFavorite ? .red : .white)
                        .padding(8)
                        .background(.ultraThinMaterial)
                        .clipShape(Circle())
                }
                .padding(10)
            }
            .clipped()

            // Info
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(restaurant.name)
                        .font(.headline)
                        .foregroundStyle(.primary)
                    Spacer()
                    if restaurant.isFreeDelivery {
                        Text("Miễn phí ship")
                            .font(.caption2)
                            .fontWeight(.medium)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(.green.opacity(0.12))
                            .foregroundStyle(.green)
                            .clipShape(Capsule())
                    }
                }

                HStack(spacing: 12) {
                    Label(restaurant.category, systemImage: "tag")
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Label(String(format: "%.1f", restaurant.rating),
                          systemImage: "star.fill")
                        .font(.caption)
                        .foregroundStyle(.orange)

                    Label(restaurant.deliveryTime,
                          systemImage: "clock")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(12)
            .background(Color(.systemBackground))
        }
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.15), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: 4)
    }
}
