import Foundation

@MainActor
protocol Routing: AnyObject {
    func push(_ route: AppRoute)
    func pop()
    func popToRoot()
}
