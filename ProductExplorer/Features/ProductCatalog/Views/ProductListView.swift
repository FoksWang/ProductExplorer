import SwiftUI

struct ProductListView: View {
    @StateObject private var viewModel = ProductListViewModel()
    @State private var retryCount = 0
    @State private var filter = ProductFilter()
    @AppStorage("isDarkMode") private var isDarkMode = false
    
    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Products")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            isDarkMode.toggle()
                        } label: {
                            Label(
                                isDarkMode ? "Use light mode" : "Use dark mode",
                                systemImage: isDarkMode ? "sun.max" : "moon"
                            )
                            .labelStyle(.titleAndIcon)
                        }
                    }
                }
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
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
                let results = filter.apply(to: products)
                let categories = Set(products.map(\.category)).sorted()
                
                List {
                    Picker("Category", selection: $filter.category) {
                        Text("All categories")
                            .tag(nil as String?)
                        
                        ForEach(categories, id: \.self) { category in
                            Text(category.capitalized)
                                .tag(Optional(category))
                        }
                    }
                    .pickerStyle(.menu)
                    
                    if results.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("No matching products.")
                            
                            Button("Clear filters") {
                                filter = ProductFilter()
                            }
                        }
                    }
                    
                    ForEach(results) { product in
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
                .searchable(
                    text: $filter.searchText,
                    prompt: "Search products"
                )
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
