import Foundation

struct FoodCategory: Identifiable {

    let id = UUID()
    let name: String
    let icon: String   // SF Symbol name

    static let all = FoodCategory(name: "Tất cả", icon: "square.grid.2x2")

    static let sampleCategories: [FoodCategory] = [
        FoodCategory(name: "Tất cả",  icon: "square.grid.2x2"),
        FoodCategory(name: "Pizza",   icon: "fork.knife"),
        FoodCategory(name: "Phở",     icon: "cup.and.saucer"),
        FoodCategory(name: "Sushi",   icon: "fish"),
        FoodCategory(name: "Burger",  icon: "menucard"),
        FoodCategory(name: "Dessert", icon: "birthday.cake")
    ]
}
