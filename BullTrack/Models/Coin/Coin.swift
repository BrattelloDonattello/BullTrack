import Foundation

struct Coin: Codable {
    let symbol, priceChange, priceChangePercent, weightedAvgPrice: String
    let prevClosePrice, lastPrice, lastQty, bidPrice: String
    let bidQty, askPrice, askQty, openPrice: String
    let highPrice, lowPrice, volume, quoteVolume: String
    let openTime, closeTime, firstID, lastID: Int
    let count: Int

    enum CodingKeys: String, CodingKey {
        case symbol, priceChange, priceChangePercent, weightedAvgPrice, prevClosePrice, lastPrice, lastQty, bidPrice, bidQty, askPrice, askQty, openPrice, highPrice, lowPrice, volume, quoteVolume, openTime, closeTime
        case firstID = "firstId"
        case lastID = "lastId"
        case count
    }
}
