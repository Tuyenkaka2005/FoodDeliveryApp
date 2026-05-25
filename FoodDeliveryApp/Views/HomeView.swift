import SwiftUI

struct HomeView: View {

    @StateObject private var viewModel = RestaurantViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {

                    // Hero greeting
                    HeroHeaderView()
                        .padding(.horizontal)
                        .padding(.top, 8)
                        .padding(.bottom, 12)

                    // Category chips
                    CategoryFilterView(
                        categories: viewModel.categories,
                        selected: $viewModel.selectedCategory
                    )
                    .padding(.bottom, 12)

                    // Restaurant list
                    if viewModel.isLoading {
                        ProgressView("Đang tải...")
                            .frame(maxWidth: .infinity, minHeight: 200)
                    } else if viewModel.filteredRestaurants.isEmpty {
                        ContentUnavailableView(
                            "Không tìm thấy",
                            systemImage: "fork.knife",
                            description: Text("Thử tìm kiếm từ khóa khác")
                        )
                        .padding(.top, 40)
                    } else {
                        LazyVStack(spacing: 16) {
                            ForEach(viewModel.filteredRestaurants) { restaurant in
                                NavigationLink {
                                    RestaurantDetailView(restaurant: restaurant)
                                } label: {
                                    RestaurantCard(
                                        restaurant: restaurant,
                                        isFavorite: viewModel.isFavorite(restaurant),
                                        onFavorite: {
                                            viewModel.toggleFavorite(restaurant)
                                        }
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .navigationTitle("🍽 Food Delivery")
            .navigationBarTitleDisplayMode(.large)
            .searchable(
                text: $viewModel.searchText,
                prompt: "Tìm nhà hàng, món ăn..."
            )
            .onAppear {
                viewModel.loadRestaurants()
            }
        }
    }
}

// MARK: - Hero Header
private struct HeroHeaderView: View {
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Giao hàng đến")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                HStack(spacing: 4) {
                    Image(systemName: "location.fill")
                        .font(.caption)
                        .foregroundStyle(.orange)
                    Text("Hoàn Kiếm, Hà Nội")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                }
            }
            Spacer()
        }
    }
}
