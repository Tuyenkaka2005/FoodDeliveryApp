import SwiftUI

struct CartItemView: View {

    let item: CartItem
    @EnvironmentObject var cartVM: CartViewModel

    var body: some View {
        HStack(spacing: 12) {

            // Image
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.orange.opacity(0.1))
                .frame(width: 56, height: 56)
                .overlay(
                    Image(systemName: item.food.image)
                        .font(.title3)
                        .foregroundStyle(.orange.opacity(0.7))
                )

            // Name + Price
            VStack(alignment: .leading, spacing: 4) {
                Text(item.food.name)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .lineLimit(1)

                Text(item.food.formattedPrice)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            // Quantity control
            HStack(spacing: 10) {
                Button {
                    cartVM.removeFromCart(food: item.food)
                } label: {
                    Image(systemName: "minus.circle.fill")
                        .foregroundStyle(.gray)
                }

                Text("\(item.quantity)")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .frame(minWidth: 20, alignment: .center)

                Button {
                    cartVM.addToCart(food: item.food)
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .foregroundStyle(.orange)
                }
            }

            // Subtotal
            Text(item.formattedSubtotal)
                .font(.subheadline)
                .fontWeight(.semibold)
                .frame(minWidth: 52, alignment: .trailing)
        }
        .padding(.vertical, 4)
    }
}
