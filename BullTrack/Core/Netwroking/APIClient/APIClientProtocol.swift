import Foundation
import SwiftUI

protocol APIClientProtocol {
    func fetchAllCoins<T: Decodable>(endpoint: Endpoint) async throws -> T
}
