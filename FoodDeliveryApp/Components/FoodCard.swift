import SwiftUI

struct FoodCard: View {

    let food: Food
    @EnvironmentObject var cartVM: CartViewModel

    private var quantity: Int {
        cartVM.quantity(for: food)
    }

    var body: some View {
        HStack(spacing: 12) {

            // Food image
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.orange.opacity(0.1))
                .frame(width: 90, height: 90)
                .overlay(
                    Image(systemName: food.image)
                        .font(.system(size: 36))
                        .foregroundStyle(.orange.opacity(0.7))
                )

            // Info
            VStack(alignment: .leading, spacing: 6) {
                Text(food.name)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .lineLimit(1)

                Text(food.description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)

                Text(food.formattedPrice)
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundStyle(.orange)
            }

            Spacer()

            // Quantity control
            if quantity == 0 {
                Button {
                    cartVM.addToCart(food: food)
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                        .foregroundStyle(.orange)
                }
            } else {
                HStack(spacing: 8) {
                    Button {
                        cartVM.removeFromCart(food: food)
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .font(.title3)
                            .foregroundStyle(.gray)
                    }

                    Text("\(quantity)")
                        .font(.subheadline)
                        .fontWeight(.bold)
                        .frame(minWidth: 20)

                    Button {
                        cartVM.addToCart(food: food)
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                            .foregroundStyle(.orange)
                    }
                }
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
        .contentShape(Rectangle())
        .animation(.spring(duration: 0.2), value: quantity)
    }
}
