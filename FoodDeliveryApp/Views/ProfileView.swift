import SwiftUI

struct ProfileView: View {

    var body: some View {
        NavigationStack {
            List {
                // Avatar
                Section {
                    HStack(spacing: 16) {
                        Circle()
                            .fill(Color.orange.opacity(0.2))
                            .frame(width: 60, height: 60)
                            .overlay(
                                Text("HN")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundStyle(.orange)
                            )
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Người dùng")
                                .font(.headline)
                            Text("user@example.com")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }

                Section("Tài khoản") {
                    Label("Địa chỉ đã lưu", systemImage: "location.fill")
                    Label("Lịch sử đơn hàng", systemImage: "clock")
                    Label("Phương thức thanh toán", systemImage: "creditcard")
                }

                Section("Hỗ trợ") {
                    Label("Trung tâm trợ giúp", systemImage: "questionmark.circle")
                    Label("Liên hệ chúng tôi", systemImage: "envelope")
                    Label("Điều khoản dịch vụ", systemImage: "doc.text")
                }

                Section {
                    Button(role: .destructive) {
                        // Logout
                    } label: {
                        Label("Đăng xuất", systemImage: "rectangle.portrait.and.arrow.right")
                    }
                }
            }
            .navigationTitle("Tài khoản")
        }
    }
}
