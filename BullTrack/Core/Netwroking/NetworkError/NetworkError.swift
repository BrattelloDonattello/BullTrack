import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case unauthorized
    case serverError(Int)
    case noInternet
    case timeout
    case decodingError(Error)
    case unknown(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Некорректный URL"

        case .invalidResponse:
            return "Некорректный ответ сервера"

        case .unauthorized:
            return "Требуется авторизация"

        case .serverError(let code):
            return "Ошибка сервера: \(code)"

        case .noInternet:
            return "Нет подключения к интернету"

        case .timeout:
            return "Время ожидания истекло"

        case .decodingError(let error):
            return "Ошибка обработки данных: \(error)"

        case .unknown(let error):
            return error.localizedDescription
        }
    }
}
