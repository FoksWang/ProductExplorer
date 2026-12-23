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
    
    static let coffee = Product(
        id: 2,
        title: "Coffee",
        description: "",
        price: 8,
        category: "groceries",
        thumbnail: nil,
        images: nil
    )
    
    static let teaCup = Product(
        id: 3,
        title: "Tea Cup",
        description: "",
        price: 12,
        category: "home",
        thumbnail: nil,
        images: nil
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
