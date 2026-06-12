import SwiftUI
import Combine

@MainActor
struct HomeCoordinator {
    let container: AppContainer
    
    @ViewBuilder
    func build(route: HomeRoute) -> some View {
        switch route {
        case .home:
            HomeView()
        }
    }
}
