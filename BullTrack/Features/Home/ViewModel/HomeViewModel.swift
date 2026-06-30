import Foundation
import Combine

@MainActor
final class HomeViewModel: ObservableObject {
    @Published var coins: [Coin] = []
    
    @Published var isLoading = false
    
    @Published var errorMessage: String?
    
    private let repository: AllCoin24HRepositoryProtocol
    
    init(repository: AllCoin24HRepositoryProtocol) {
        self.repository = repository
    }
    
    func fetchAllCoin() async {
        isLoading = true
        
        defer {
            isLoading = false
        }
        
        do {
            coins = try await repository.fetchAllCoin()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
