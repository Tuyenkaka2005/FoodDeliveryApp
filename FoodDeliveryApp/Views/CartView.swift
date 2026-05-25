import SwiftUI

struct CartView: View {

    @EnvironmentObject var cartVM: CartViewModel
    @State private var showCheckout = false

    var body: some View {
        NavigationStack {
            Group {
                if cartVM.isEmpty {
                    // Empty state
                    ContentUnavailableView(
                        "Giỏ hàng trống",
                        systemImage: "cart",
                        description: Text("Thêm món ăn từ các nhà hàng để bắt đầu")
                    )
                } else {
                    List {
                        // Cart items
                        Section("Món đã chọn") {
                            ForEach(cartVM.items) { item in
                                CartItemView(item: item)
                            }
                            .onDelete { offsets in
                                cartVM.deleteItem(at: offsets)
                            }
                        }

                        // Order summary
                        Section("Chi tiết đơn hàng") {
                            OrderSummaryView(cartVM: cartVM)
                        }
                    }
                }
            }
            .navigationTitle("Giỏ hàng")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                if !cartVM.isEmpty {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Xóa tất cả", role: .destructive) {
                            cartVM.clearCart()
                        }
                        .font(.caption)
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                if !cartVM.isEmpty {
                    VStack(spacing: 0) {
                        Divider()
                        Button {
                            showCheckout = true
                        } label: {
                            HStack {
                                Text("Đặt hàng")
                                    .fontWeight(.semibold)
                                Spacer()
                                Text(cartVM.formattedTotal)
                                    .fontWeight(.bold)
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(.orange)
                            .foregroundStyle(.white)
                        }
                        .padding(.horizontal)
                        .padding(.vertical, 8)
                        .background(.regularMaterial)
                    }
                }
            }
            .navigationDestination(isPresented: $showCheckout) {
                CheckoutView()
            }
        }
    }
}

// MARK: - Order Summary
private struct OrderSummaryView: View {
    let cartVM: CartViewModel

    var body: some View {
        VStack(spacing: 8) {
            summaryRow("Tạm tính", value: cartVM.formattedTotal)
            summaryRow("Phí giao hàng", value: "Miễn phí", valueColor: .green)
            summaryRow("Thuế (VAT 10%)",
                       value: String(format: "$%.2f", cartVM.totalPrice * 0.1))

            Divider()

            HStack {
                Text("Tổng cộng")
                    .font(.headline)
                Spacer()
                Text(String(format: "$%.2f", cartVM.totalPrice * 1.1))
                    .font(.headline)
                    .foregroundStyle(.orange)
            }
        }
    }

    private func summaryRow(_ label: String, value: String, valueColor: Color = .primary) -> some View {
        HStack {
            Text(label)
                .foregroundStyle(.secondary)
                .font(.subheadline)
            Spacer()
            Text(value)
                .font(.subheadline)
                .foregroundStyle(valueColor)
        }
    }
}
