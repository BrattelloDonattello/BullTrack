import Foundation

protocol DeepLinkHandling {
    func handle(url: URL) -> AppRoute?
}

final class DeepLinkHandler: DeepLinkHandling {
    func handle(url: URL) -> AppRoute? {
        let components = URLComponents(url: url, resolvingAgainstBaseURL: false)
        
        switch components?.host {
        case "":
            return .home(.home)
        default:
            return nil
        }
    }
}
