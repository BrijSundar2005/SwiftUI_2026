//
//  ProductService.swift
//  ObservedObject_Product
//
//  Created by Brij Sundar on 03/04/26.
//

class ProductService {
    func fetchProducts() async throws -> [Product] {
        try await Task.sleep(nanoseconds: 1_000_000_000)
        return [
            Product(id: 1, name: "Laptop", price: 999.99),
            Product(id: 2, name: "Phone", price: 499.99),
            Product(id: 3, name: "iPhone", price: 60000),
            Product(id: 4, name: "Mac Book Pro", price: 90000),
        ]
    }
}
