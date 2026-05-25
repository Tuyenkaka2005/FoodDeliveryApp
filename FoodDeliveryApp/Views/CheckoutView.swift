import SwiftUI

struct CheckoutView: View {

    @EnvironmentObject var cartVM: CartViewModel
    @Environment(\.dismiss) var dismiss

    @State private var address = ""
    @State private var note = ""
    @State private var paymentMethod = "Tiền mặt"
    @State private var showSuccess = false

    let paymentOptions = ["Tiền mặt", "Chuyển khoản", "Ví Momo", "ZaloPay"]

    private var canPlaceOrder: Bool {
        !address.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                // Delivery address
                Section("Địa chỉ giao hàng") {
                    TextField("Nhập địa chỉ đầy đủ...", text: $address, axis: .vertical)
                        .lineLimit(2...4)

                    TextField("Ghi chú cho shipper (tuỳ chọn)", text: $note, axis: .vertical)
                        .lineLimit(1...3)
                }

                // Map
                Section("Vị trí trên bản đồ") {
                    DeliveryMapView()
                        .frame(height: 200)
                        .listRowInsets(EdgeInsets())
                }

                // Payment
                Section("Phương thức thanh toán") {
                    Picker("Thanh toán", selection: $paymentMethod) {
                        ForEach(paymentOptions, id: \.self) { method in
                            Text(method).tag(method)
                        }
                    }
                    .pickerStyle(.menu)
                }

                // Order summary
                Section("Tóm tắt đơn hàng") {
                    ForEach(cartVM.items) { item in
                        HStack {
                            Text(item.food.name)
                                .font(.subheadline)
                            Spacer()
                            Text("x\(item.quantity)")
                                .foregroundStyle(.secondary)
                                .font(.subheadline)
                            Text(item.formattedSubtotal)
                                .font(.subheadline)
                                .fontWeight(.medium)
                        }
                    }

                    HStack {
                        Text("Tổng cộng")
                            .fontWeight(.semibold)
                        Spacer()
                        Text(cartVM.formattedTotal)
                            .fontWeight(.bold)
                            .foregroundStyle(.orange)
                    }
                    .padding(.top, 4)
                }

                // Place order button
                Section {
                    Button {
                        cartVM.placeOrder(
                            address: address,
                            restaurantName: "Nhà hàng"
                        )
                        showSuccess = true
                    } label: {
                        HStack {
                            Spacer()
                            Text("Đặt đơn hàng")
                                .fontWeight(.bold)
                                .foregroundStyle(.white)
                            Spacer()
                        }
                    }
                    .listRowBackground(
                        canPlaceOrder ? Color.orange : Color.gray
                    )
                    .disabled(!canPlaceOrder)
                }
            }
            .navigationTitle("Thanh toán")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(isPresented: $showSuccess) {
                SuccessView()
                    .navigationBarBackButtonHidden(true)
            }
        }
    }
}
