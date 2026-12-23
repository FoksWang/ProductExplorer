import Foundation
import Combine

@MainActor
final class ProductListViewModel: ObservableObject {
    enum State {
        case loading
        case loaded([Product])
        case failed(Error)
    }
    
    @Published private(set) var state: State = .loading
    
    private let repository: ProductFetching
    
    init(repository: ProductFetching = ProductRepository()) {
        self.repository = repository
    }
    
    func load() async {
        state = .loading
        
        do {
            let products = try await repository.fetchProducts()
            
            guard !Task.isCancelled else { return }
            
            state = .loaded(products)
            
        } catch {
            guard !Task.isCancelled else { return }
            
            state = .failed(error)
        }
    }
}
