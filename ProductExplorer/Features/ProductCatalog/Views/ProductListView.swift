import SwiftUI

struct ProductListView: View {
    @StateObject private var viewModel = ProductListViewModel()
    @State private var retryCount = 0
    
    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Products")
        }
        .task(id: retryCount) {
            await viewModel.load()
        }
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView("Loading products...")
            
        case .loaded(let products):
            if products.isEmpty {
                Text("No products available.")
            } else {
                List(products) { product in
                    NavigationLink {
                        ProductDetailView(product: product)
                    } label: {
                        HStack(spacing: 12) {
                            ProductImage(url: product.thumbnailURL)
                                .frame(width: 72, height: 72)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(product.title)
                                    .font(.headline)
                                
                                Text(product.category.capitalized)
                                    .foregroundStyle(.secondary)
                                
                                Text(product.price, format: .productPrice)
                            }
                        }
                    }
                }
            }
            
        case .failed(let error):
            VStack(spacing: 12) {
                Text("Couldn't load products.")
                
                Text(error.localizedDescription)
                    .foregroundStyle(.secondary)
                
                Button("Retry") {
                    retryCount += 1
                }
            }
            .multilineTextAlignment(.center)
            .padding()
        }
    }
}
