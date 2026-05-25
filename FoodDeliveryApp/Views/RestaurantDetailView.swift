import SwiftUI

struct RestaurantDetailView: View {

    let restaurant: Restaurant

    @EnvironmentObject var cartVM: CartViewModel
    @State private var showCart = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                // Hero image
                RestaurantHeroView(restaurant: restaurant)

                // Info section
                RestaurantInfoSection(restaurant: restaurant)
                    .padding()

                Divider()

                // Food menu grouped by category
                let grouped = Dictionary(grouping: restaurant.foods) { $0.category }
                let sortedKeys = grouped.keys.sorted()

                ForEach(sortedKeys, id: \.self) { category in
                    VStack(alignment: .leading, spacing: 0) {
                        Text(category)
                            .font(.headline)
                            .padding(.horizontal)
                            .padding(.top, 16)
                            .padding(.bottom, 8)

                        ForEach(grouped[category] ?? []) { food in
                            FoodCard(food: food)
                            Divider()
                                .padding(.leading, 120)
                        }
                    }
                }

                Spacer(minLength: 80)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            if !cartVM.isEmpty {
                CartSummaryBar(
                    itemCount: cartVM.totalItemCount,
                    total: cartVM.formattedTotal
                ) {
                    showCart = true
                }
            }
        }
        .navigationDestination(isPresented: $showCart) {
            CartView()
        }
    }
}

// MARK: - Hero
private struct RestaurantHeroView: View {
    let restaurant: Restaurant
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Rectangle()
                .fill(Color.orange.opacity(0.15))
                .frame(maxWidth: .infinity)
                .frame(height: 200)
                .overlay(
                    Image(systemName: restaurant.image)
                        .font(.system(size: 72))
                        .foregroundStyle(.orange.opacity(0.6))
                )
        }
    }
}

// MARK: - Info
private struct RestaurantInfoSection: View {
    let restaurant: Restaurant
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(restaurant.name)
                .font(.title2)
                .fontWeight(.bold)

            HStack(spacing: 12) {
                Label(restaurant.category, systemImage: "tag")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Label(String(format: "%.1f", restaurant.rating),
                      systemImage: "star.fill")
                    .font(.subheadline)
                    .foregroundStyle(.orange)

                Label(restaurant.deliveryTime,
                      systemImage: "clock")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            if restaurant.isFreeDelivery {
                Label("Miễn phí giao hàng", systemImage: "checkmark.circle.fill")
                    .font(.caption)
                    .foregroundStyle(.green)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(.green.opacity(0.1))
                    .clipShape(Capsule())
            } else {
                Label(String(format: "Phí giao: $%.2f", restaurant.deliveryFee),
                      systemImage: "bicycle")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

// MARK: - Cart Summary Bar
private struct CartSummaryBar: View {
    let itemCount: Int
    let total: String
    let action: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Divider()
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("\(itemCount) món")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text(total)
                        .font(.headline)
                }
                Spacer()
                Button("Xem giỏ hàng →", action: action)
                    .buttonStyle(.borderedProminent)
                    .tint(.orange)
            }
            .padding()
            .background(.regularMaterial)
        }
    }
}
