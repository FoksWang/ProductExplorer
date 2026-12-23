import SwiftUI

struct ProductDetailView: View {
    let product: Product

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ProductImage(url: product.detailImageURL)
                    .frame(height: 200)

                Text(product.title)
                    .font(.title2.bold())
                    .accessibilityIdentifier("productDetailTitle")

                Text(product.price, format: .productPrice)
                    .font(.headline)

                Text(product.description)
            }
            .padding()
        }
        .navigationTitle("Product Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
