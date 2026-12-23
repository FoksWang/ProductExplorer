import Foundation
import Testing
@testable import ProductExplorer

struct ProductCacheTests {
    
    @Test
    func savesAndReloadProducts() async throws {
        let file = URL.temporaryDirectory.appending(path: UUID().uuidString)
        
        defer {
            try? FileManager.default.removeItem(at: file)
        }
        
        try await ProductCache(file: file).save([.tea])
        
        let products = try await ProductCache(file: file).load()
        
        #expect(products.map(\.id) == [1])
        #expect(products.first?.title == "Tea")
    }
}
