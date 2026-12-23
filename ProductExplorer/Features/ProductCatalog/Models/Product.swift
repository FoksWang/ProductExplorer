import Foundation

nonisolated struct Product: Identifiable, Codable {
    let id: Int
    let title: String
    let description: String
    let price: Decimal
    let category: String
    let thumbnail: String?
    let images: [String]?
    
    var thumbnailURL: URL? {
        thumbnail.flatMap { URL(string: $0) }
    }
    
    var detailImageURL: URL? {
        images?.first.flatMap { URL(string: $0) } ?? thumbnailURL
    }
}

nonisolated struct ProductResponse: Decodable {
    let products: [Product]
}
