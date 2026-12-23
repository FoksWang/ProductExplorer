import Foundation

nonisolated protocol ProductFetching {
    func fetchProducts() async throws -> [Product]
}

nonisolated struct ProductAPI: ProductFetching {
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func fetchProducts() async throws -> [Product] {
        let endpoint = "https://dummyjson.com/products?limit=0&select=id,title,description,price,category,thumbnail,images"
        
        guard let url = URL(string: endpoint) else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await session.data(from: url)
        
        guard let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder()
            .decode(ProductResponse.self, from: data)
            .products
    }
}
