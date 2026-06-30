import Foundation

final class AllCoin24HRepository: AllCoin24HRepositoryProtocol {
    private let network: APIClientProtocol
    
    init(network: APIClientProtocol) {
        self.network = network
    }
    
    func fetchAllCoin() async throws -> [Coin] {
        try await network.fetchAllCoins(endpoint: .allCoin24H)
    }
}
