import Foundation

enum AppRoute: Hashable, Codable {
    case home(HomeRoute)
}

enum HomeRoute: Hashable, Codable {
    case home
}
