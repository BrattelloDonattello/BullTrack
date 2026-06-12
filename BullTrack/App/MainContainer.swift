import SwiftUI

struct MainContainer: View {
    @StateObject private var coordinator: AppCoordinator
    
    init(coordinator: AppCoordinator) {
        _coordinator = StateObject(wrappedValue: coordinator)
    }
    
    var body: some View {
        NavigationStack(path: $coordinator.store.path) {
            coordinator.build(route: .home(.home))
                .navigationDestination(for: AppRoute.self) { route in
                    coordinator.build(route: route)
                }
        }
        .environmentObject(coordinator)
        .onOpenURL { url in
            coordinator.handle(url: url)
        }
    }
}
