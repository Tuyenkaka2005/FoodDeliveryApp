import Foundation

@MainActor
class RestaurantViewModel: ObservableObject {

    // MARK: - Published
    @Published var restaurants: [Restaurant] = []
    @Published var searchText: String = ""
    @Published var selectedCategory: String = "Tất cả"
    @Published var isLoading: Bool = false
    @Published var favoriteIDs: Set<UUID> = []

    // MARK: - Dependencies
    private let service = RestaurantService()

    // MARK: - Computed
    var filteredRestaurants: [Restaurant] {
        var result = restaurants

        // Filter by category
        if selectedCategory != "Tất cả" {
            result = result.filter { $0.category == selectedCategory }
        }

        // Filter by search text
        if !searchText.isEmpty {
            result = result.filter {
                $0.name.localizedCaseInsensitiveContains(searchText) ||
                $0.category.localizedCaseInsensitiveContains(searchText)
            }
        }

        return result
    }

    var categories: [String] {
        let cats = restaurants.map { $0.category }
        let unique = Array(Set(cats)).sorted()
        return ["Tất cả"] + unique
    }

    // MARK: - Methods
    func loadRestaurants() {
        isLoading = true
        // Simulate async delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            guard let self else { return }
            self.restaurants = self.service.fetchRestaurants()
            self.isLoading = false
        }
    }

    func toggleFavorite(_ restaurant: Restaurant) {
        if favoriteIDs.contains(restaurant.id) {
            favoriteIDs.remove(restaurant.id)
        } else {
            favoriteIDs.insert(restaurant.id)
        }
    }

    func isFavorite(_ restaurant: Restaurant) -> Bool {
        favoriteIDs.contains(restaurant.id)
    }
}
