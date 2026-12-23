import Foundation

nonisolated struct ProductFilter {
    
    var searchText = ""
    var category: String?
    
    func apply(to products: [Product]) -> [Product] {
        let query = searchText.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        
        return products.filter { product in
            let matchesSearch = query.isEmpty || product.title.localizedCaseInsensitiveContains(query)
            
            let matchesCategory = category == nil || product.category == category
            
            return matchesSearch && matchesCategory
        }
    }
}
