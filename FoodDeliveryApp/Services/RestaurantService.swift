import Foundation
import CoreLocation

class RestaurantService {

    func fetchRestaurants() -> [Restaurant] {
        [
            Restaurant(
                name: "Pizza House",
                image: "pizza",
                category: "Pizza",
                rating: 4.8,
                deliveryTime: "20–30 phút",
                deliveryFee: 0,
                location: CLLocationCoordinate2D(latitude: 21.0285, longitude: 105.8542),
                foods: [
                    Food(name: "Pepperoni Pizza",
                         image: "flame.fill",
                         price: 12.99,
                         description: "Pizza với pepperoni cay, phô mai kéo sợi",
                         category: "Pizza"),
                    Food(name: "Margherita",
                         image: "star.fill",
                         price: 10.99,
                         description: "Sốt cà chua tươi, phô mai mozzarella",
                         category: "Pizza"),
                    Food(name: "BBQ Chicken Pizza",
                         image: "flame",
                         price: 13.99,
                         description: "Gà nướng BBQ, hành tây, ớt chuông",
                         category: "Pizza"),
                    Food(name: "Caesar Salad",
                         image: "leaf.fill",
                         price: 7.99,
                         description: "Xà lách tươi, crouton, sốt Caesar",
                         category: "Salad"),
                    Food(name: "Tiramisu",
                         image: "cup.and.saucer.fill",
                         price: 6.99,
                         description: "Bánh tiramisu Ý thượng hạng",
                         category: "Dessert")
                ]
            ),

            Restaurant(
                name: "Phở Hà Nội",
                image: "cup.and.saucer",
                category: "Phở",
                rating: 4.9,
                deliveryTime: "15–25 phút",
                deliveryFee: 1.5,
                location: CLLocationCoordinate2D(latitude: 21.0295, longitude: 105.8512),
                foods: [
                    Food(name: "Phở Bò Tái",
                         image: "drop.fill",
                         price: 5.99,
                         description: "Phở truyền thống với thịt bò tái",
                         category: "Phở"),
                    Food(name: "Phở Gà",
                         image: "bird.fill",
                         price: 5.49,
                         description: "Phở gà nước trong, thịt mềm",
                         category: "Phở"),
                    Food(name: "Bún Bò Huế",
                         image: "flame.fill",
                         price: 6.49,
                         description: "Bún bò cay đặc trưng miền Trung",
                         category: "Bún"),
                    Food(name: "Chả Giò",
                         image: "sparkles",
                         price: 4.99,
                         description: "Chả giò chiên giòn, nhân thịt rau",
                         category: "Khai vị")
                ]
            ),

            Restaurant(
                name: "Sushi Sakura",
                image: "fish",
                category: "Sushi",
                rating: 4.7,
                deliveryTime: "30–45 phút",
                deliveryFee: 2.0,
                location: CLLocationCoordinate2D(latitude: 21.0275, longitude: 105.8560),
                foods: [
                    Food(name: "Salmon Nigiri",
                         image: "fish.fill",
                         price: 8.99,
                         description: "Cá hồi tươi trên cơm sushi",
                         category: "Nigiri"),
                    Food(name: "Dragon Roll",
                         image: "flame.fill",
                         price: 14.99,
                         description: "Cuộn rồng với bơ, tôm tempura",
                         category: "Maki"),
                    Food(name: "Edamame",
                         image: "leaf",
                         price: 3.99,
                         description: "Đậu edamame luộc muối biển",
                         category: "Khai vị"),
                    Food(name: "Miso Soup",
                         image: "cup.and.saucer",
                         price: 2.99,
                         description: "Súp miso truyền thống",
                         category: "Súp")
                ]
            ),

            Restaurant(
                name: "Burger Bros",
                image: "menucard",
                category: "Burger",
                rating: 4.5,
                deliveryTime: "20–35 phút",
                deliveryFee: 0,
                location: CLLocationCoordinate2D(latitude: 21.0300, longitude: 105.8530),
                foods: [
                    Food(name: "Classic Smash Burger",
                         image: "flame.fill",
                         price: 9.99,
                         description: "Bò smash, phô mai American, sốt đặc biệt",
                         category: "Burger"),
                    Food(name: "Chicken Crispy",
                         image: "bird",
                         price: 8.99,
                         description: "Gà chiên giòn, coleslaw, sốt mayonnaise",
                         category: "Burger"),
                    Food(name: "Loaded Fries",
                         image: "sparkles",
                         price: 5.99,
                         description: "Khoai tây chiên phủ phô mai, bacon",
                         category: "Sides"),
                    Food(name: "Chocolate Shake",
                         image: "cup.and.saucer.fill",
                         price: 4.99,
                         description: "Sinh tố chocolate đặc mịn",
                         category: "Đồ uống")
                ]
            ),

            Restaurant(
                name: "Sweet Dreams Bakery",
                image: "birthday.cake",
                category: "Dessert",
                rating: 4.6,
                deliveryTime: "25–40 phút",
                deliveryFee: 1.0,
                location: CLLocationCoordinate2D(latitude: 21.0265, longitude: 105.8545),
                foods: [
                    Food(name: "Croissant Bơ",
                         image: "star.fill",
                         price: 3.49,
                         description: "Bánh croissant bơ Pháp, vỏ giòn",
                         category: "Bánh"),
                    Food(name: "Tiramisu",
                         image: "cup.and.saucer.fill",
                         price: 5.99,
                         description: "Tiramisu mascarpone, cà phê Ý",
                         category: "Bánh"),
                    Food(name: "Matcha Latte",
                         image: "leaf.fill",
                         price: 4.49,
                         description: "Matcha Nhật Bản với sữa tươi",
                         category: "Đồ uống"),
                    Food(name: "Bánh Mì Sandwich",
                         image: "fork.knife",
                         price: 4.99,
                         description: "Bánh mì giòn, pate, thịt nguội",
                         category: "Bánh mì")
                ]
            )
        ]
    }
}
