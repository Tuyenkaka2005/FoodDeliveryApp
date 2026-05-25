import SwiftUI

struct SuccessView: View {

    @EnvironmentObject var cartVM: CartViewModel
    @State private var showMap = false
    @State private var currentStatus: OrderStatus = .confirmed
    @State private var timer: Timer? = nil

    private let statusFlow: [OrderStatus] = [
        .confirmed, .preparing, .picked, .delivering, .delivered
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                // Success icon
                VStack(spacing: 12) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 80))
                        .foregroundStyle(.green)
                        .symbolEffect(.bounce)

                    Text("Đặt hàng thành công!")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("Đơn hàng đang được xử lý")
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 32)

                // Order status tracker
                OrderStatusTracker(currentStatus: currentStatus)
                    .padding(.horizontal)

                // Driver info
                DriverInfoCard()
                    .padding(.horizontal)

                // Actions
                VStack(spacing: 12) {
                    Button {
                        showMap = true
                    } label: {
                        Label("Theo dõi trên bản đồ", systemImage: "map.fill")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.orange)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }

                    NavigationLink("Về trang chủ") {
                        // Pop to root handled by tab
                    }
                    .buttonStyle(.bordered)
                    .frame(maxWidth: .infinity)
                }
                .padding(.horizontal)
                .padding(.bottom, 32)
            }
        }
        .navigationTitle("Đơn hàng")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showMap) {
            NavigationStack {
                DeliveryMapView()
                    .navigationTitle("Theo dõi giao hàng")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            Button("Đóng") { showMap = false }
                        }
                    }
            }
        }
        .onAppear {
            startStatusSimulation()
        }
        .onDisappear {
            timer?.invalidate()
        }
    }

    // Simulate order progressing
    private func startStatusSimulation() {
        var step = 0
        timer = Timer.scheduledTimer(withTimeInterval: 4, repeats: true) { _ in
            step += 1
            if step < statusFlow.count {
                withAnimation(.spring) {
                    currentStatus = statusFlow[step]
                }
            } else {
                timer?.invalidate()
            }
        }
    }
}

// MARK: - Order Status Tracker
struct OrderStatusTracker: View {
    let currentStatus: OrderStatus

    private let allStatuses: [OrderStatus] = [
        .confirmed, .preparing, .picked, .delivering, .delivered
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Trạng thái đơn hàng")
                .font(.headline)
                .padding(.bottom, 12)

            ForEach(Array(allStatuses.enumerated()), id: \.element) { index, status in
                HStack(spacing: 12) {
                    // Status indicator
                    ZStack {
                        Circle()
                            .fill(isCompleted(status) ? Color.orange : Color.gray.opacity(0.2))
                            .frame(width: 32, height: 32)

                        Image(systemName: status.icon)
                            .font(.caption)
                            .foregroundStyle(isCompleted(status) ? .white : .gray)
                    }

                    VStack(alignment: .leading, spacing: 2) {
                        Text(status.rawValue)
                            .font(.subheadline)
                            .fontWeight(isCurrent(status) ? .semibold : .regular)
                            .foregroundStyle(isCompleted(status) ? .primary : .secondary)

                        if isCurrent(status) {
                            Text("Đang xử lý...")
                                .font(.caption)
                                .foregroundStyle(.orange)
                        }
                    }

                    Spacer()

                    if isCompleted(status) && !isCurrent(status) {
                        Image(systemName: "checkmark")
                            .font(.caption)
                            .foregroundStyle(.green)
                    }
                }

                // Connector line
                if index < allStatuses.count - 1 {
                    Rectangle()
                        .fill(isCompleted(allStatuses[index + 1]) ? Color.orange : Color.gray.opacity(0.2))
                        .frame(width: 2, height: 20)
                        .padding(.leading, 15)
                }
            }
        }
        .padding()
        .background(Color(.systemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private func isCompleted(_ status: OrderStatus) -> Bool {
        let allStatuses = OrderStatus.allCases
        guard let currentIdx = allStatuses.firstIndex(of: currentStatus),
              let statusIdx = allStatuses.firstIndex(of: status) else { return false }
        return statusIdx <= currentIdx
    }

    private func isCurrent(_ status: OrderStatus) -> Bool {
        status == currentStatus
    }
}

// MARK: - Driver Info
struct DriverInfoCard: View {
    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(Color.blue.opacity(0.15))
                .frame(width: 48, height: 48)
                .overlay(
                    Text("TL")
                        .fontWeight(.semibold)
                        .foregroundStyle(.blue)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text("Trần Long")
                    .fontWeight(.semibold)
                Text("Honda Wave · 29A-456.78")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            HStack(spacing: 12) {
                Button {
                    // Call action
                } label: {
                    Image(systemName: "phone.fill")
                        .padding(10)
                        .background(Color.green.opacity(0.1))
                        .foregroundStyle(.green)
                        .clipShape(Circle())
                }

                Button {
                    // Message action
                } label: {
                    Image(systemName: "message.fill")
                        .padding(10)
                        .background(Color.blue.opacity(0.1))
                        .foregroundStyle(.blue)
                        .clipShape(Circle())
                }
            }
        }
        .padding()
        .background(Color(.systemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
