import Foundation

actor ProductCache {
    private let file: URL
    
    init(file: URL = URL.applicationSupportDirectory.appending(path: "products.json")) {
        self.file = file
    }
    
    func save(_ products: [Product]) throws {
        try FileManager.default.createDirectory(at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
        
        let data = try JSONEncoder().encode(products)
        
        try data.write(to: file, options: .atomic)
        
        var url = file
        var values = URLResourceValues()
        values.isExcludedFromBackup = true
        try url.setResourceValues(values)
    }
    
    func load() throws -> [Product] {
        let data = try Data(contentsOf: file)
        
        return try JSONDecoder().decode([Product].self, from: data)
    }
}
