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
    
    private let api = ProductAPI()
    
    func load() async {
        state = .loading
        
        do {
            let products = try await api.fetchProducts()
            
            guard !Task.isCancelled else { return }
            
            state = .loaded(products)
            
        } catch {
            guard !Task.isCancelled else { return }
            
            state = .failed(error)
        }
    }
}
