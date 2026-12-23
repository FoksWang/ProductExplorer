import Testing
@testable import ProductExplorer

struct ProductFilterTests {
    private let products: [Product] = [.tea, .coffee, .teaCup]
    
    @Test
    func returnsAllProductsByDefault() {
        let result = ProductFilter().apply(to: products)
        
        #expect(result.map(\.id) == [1, 2, 3])
    }
    
    @Test(arguments: ["tea", "TEA", "  Tea  "])
    func searchesByTitle(_ query: String) {
        let filter = ProductFilter(searchText: query)
        
        let result = filter.apply(to: products)
        
        #expect(result.map(\.id) == [1, 3])
    }
    
    @Test
    func filtersByCategory() {
        let filter = ProductFilter(category: "groceries")
        
        let result = filter.apply(to: products)
        
        #expect(result.map(\.id) == [1, 2])
    }
    
    @Test
    func combineSearchAndCategory() {
        let filter = ProductFilter(searchText: "tea", category: "groceries")
        
        let result = filter.apply(to: products)
        
        #expect(result.map(\.id) == [1])
    }
    
    @Test
    func returnsEmptyWhenNoMatch() {
        let filter = ProductFilter(searchText: "coffee", category: "home")
        
        let result = filter.apply(to: products)
        
        #expect(result.isEmpty)
    }
}
