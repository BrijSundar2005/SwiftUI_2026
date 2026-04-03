//
//  ProductViewModel.swift
//  ObservedObject_Product
//
//  Created by Brij Sundar on 03/04/26.
//
import Combine

class ProductViewModel: ObservableObject {
    @Published var product: [Product] = []
    @Published var isLoading: Bool = false
    
    private let service = ProductService()
    
    func fetchProducts() async {
       isLoading = true
        do{
            let result = try await service.fetchProducts()
            await MainActor.run {
                self.product = result
                self.isLoading = false
            }
        }catch{
            print("Error \(error)")
            await MainActor.run {
                self.isLoading = false
            }
        }
    }
}
