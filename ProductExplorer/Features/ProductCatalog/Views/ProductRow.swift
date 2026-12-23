import SwiftUI

struct ProductRow: View {

    let product: Product

    var body: some View {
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
