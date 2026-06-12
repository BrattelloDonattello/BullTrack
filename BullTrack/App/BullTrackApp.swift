import SwiftUI

@main
struct BullTrackApp: App {
    private let container: AppContainer
    private let coordinator: AppCoordinator
    
    init() {
        let container = AppContainer()
        
        self.container = container
        
        self.coordinator = AppCoordinator(container: container, deepLinkHandler: DeepLinkHandler())
    }
    
    var body: some Scene {
        WindowGroup {
            MainContainer(coordinator: coordinator)
        }
    }
}
