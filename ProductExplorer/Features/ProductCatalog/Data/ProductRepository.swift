import Foundation

nonisolated struct ProductRepository: ProductFetching {
    var api: ProductFetching = ProductAPI()
    var cache = ProductCache()
    
    func fetchProducts() async throws -> [Product] {
        do {
            let products = try await api.fetchProducts()
            
            try Task.checkCancellation()
            
            try? await cache.save(products)
            
            return products
            
        } catch let error as URLError {
            try Task.checkCancellation()
            
            switch error.code {
            case .notConnectedToInternet,
                    .networkConnectionLost,
                    .timedOut,
                    .cannotFindHost,
                    .cannotConnectToHost,
                    .dnsLookupFailed:
                
                guard let products = try? await cache.load() else {
                    throw error
                }
                
                return products
                
            default:
                throw error
            }
        }
    }
}
