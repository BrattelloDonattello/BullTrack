import SwiftUI
import Combine

@MainActor
final class AppCoordinator: ObservableObject, Routing {
    @Published var store = NavigationStore()
    
    private let container: AppContainer
    private let deepLinkHandler: DeepLinkHandling
    
    init(container: AppContainer, deepLinkHandler: DeepLinkHandling) {
        self.container = container
        self.deepLinkHandler = deepLinkHandler
    }
    
    func push(_ route: AppRoute) {
        store.push(route)
    }
    
    func pop() {
        store.pop()
    }
    
    func popToRoot() {
        store.popToRoot()
    }
    
    @ViewBuilder
    func build(route: AppRoute) -> some View {
        switch route {
        case .home(let homeRoute):
            HomeCoordinator(container: container).build(route: homeRoute)
        }
    }
    
    func handle(url: URL) {
        guard let route = deepLinkHandler.handle(url: url) else {
            return
        }
        
        push(route)
    }
}
