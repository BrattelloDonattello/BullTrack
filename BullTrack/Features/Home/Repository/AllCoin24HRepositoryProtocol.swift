import Foundation
import SwiftUI

protocol AllCoin24HRepositoryProtocol {
    func fetchAllCoin() async throws -> [Coin]
}
