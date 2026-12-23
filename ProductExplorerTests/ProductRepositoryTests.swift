import Foundation
import Testing
@testable import ProductExplorer

private struct OfflineAPI: ProductFetching {
    func fetchProducts() async throws -> [Product] {
        throw URLError(.notConnectedToInternet)
    }
}

private struct OnlineAPI: ProductFetching {
    func fetchProducts() async throws -> [Product] {
        [.tea]
    }
}

struct ProductRepositoryTests {

    private let file = URL.temporaryDirectory
        .appending(path: UUID().uuidString)

    @Test
    func returnsCachedProductsWhenOffline() async throws {
        defer {
            try? FileManager.default.removeItem(at: file)
        }

        let cache = ProductCache(file: file)
        try await cache.save([.tea])

        let repository = ProductRepository(
            api: OfflineAPI(),
            cache: cache
        )

        let products = try await repository.fetchProducts()

        #expect(products.map(\.id) == [1])
    }

    @Test
    func throwsOfflineErrorWithoutCache() async {
        let repository = ProductRepository(
            api: OfflineAPI(),
            cache: ProductCache(file: file)
        )

        await #expect(throws: URLError(.notConnectedToInternet)) {
            try await repository.fetchProducts()
        }
    }

    @Test
    func cachesProductsAfterSuccessfulFetch() async throws {
        defer {
            try? FileManager.default.removeItem(at: file)
        }

        let cache = ProductCache(file: file)
        try await cache.save([.coffee])

        let repository = ProductRepository(
            api: OnlineAPI(),
            cache: cache
        )

        let products = try await repository.fetchProducts()
        let cachedProducts = try await cache.load()

        #expect(products.map(\.id) == [1])
        #expect(cachedProducts.map(\.id) == [1])
    }
}
