import Foundation
@testable import ProductExplorer

extension Product {

    static let tea = Product(
        id: 1,
        title: "Tea",
        description: "Green tea",
        price: 5.99,
        category: "groceries",
        thumbnail: "https://example.com/thumb.jpg",
        images: ["https://example.com/tea.jpg"]
    )

    static let responseJSON = """
    {
        "products": [
            {
                "id": 1,
                "title": "Tea",
                "description": "Green tea",
                "price": 5.99,
                "category": "groceries",
                "thumbnail": "https://example.com/thumb.jpg",
                "images": ["https://example.com/tea.jpg"]
            }
        ]
    }
    """
}
