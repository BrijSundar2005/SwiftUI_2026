//
//  ProductDetailsView.swift
//  ObservedObject_Product
//
//  Created by Brij Sundar on 03/04/26.
//
import SwiftUI
struct ProductDetailsView: View {
    let product: Product
    @ObservedObject var vm: ProductViewModel
    
    var body: some View {
        VStack(spacing: 16){
            Text(product.name)
                .font(Font.largeTitle.bold())
            Text("Price: \(product.price)$")
                .font(.title)
            
            Text("Count: \(vm.product.count)")
                .foregroundStyle(.gray)
        }
        .padding()
    }
}
