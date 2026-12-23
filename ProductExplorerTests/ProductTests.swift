import Foundation
import Testing
@testable import ProductExplorer

struct ProductTests {

    @Test
    func decodesProductResponse() throws {
        let response = try JSONDecoder().decode(
            ProductResponse.self,
            from: Data(Product.responseJSON.utf8)
        )

        let product = try #require(response.products.first)

        #expect(product.id == Product.tea.id)
        #expect(product.title == Product.tea.title)
        #expect(product.price == Product.tea.price)
        #expect(product.thumbnailURL?.absoluteString == "https://example.com/thumb.jpg")
        #expect(product.detailImageURL?.absoluteString == "https://example.com/tea.jpg")
    }

    @Test
    func decodesProductWithoutImages() throws {
        let json = """
        {
            "id": 1,
            "title": "Tea",
            "description": "Green tea",
            "price": 5.99,
            "category": "groceries"
        }
        """

        let product = try JSONDecoder().decode(
            Product.self,
            from: Data(json.utf8)
        )

        #expect(product.thumbnailURL == nil)
        #expect(product.detailImageURL == nil)
    }

    @Test
    func failsWhenTitleIsMissing() {
        let json = """
        {
            "id": 1,
            "description": "Green tea",
            "price": 5.99,
            "category": "groceries"
        }
        """

        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                Product.self,
                from: Data(json.utf8)
            )
        }
    }
}
