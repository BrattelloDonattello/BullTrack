import Foundation

enum Endpoint {
    case allCoin24H
    
    var path: String {
        switch self {
        case .allCoin24H:
            return "/api/v3/ticker/24hr"
        }
    }
}
