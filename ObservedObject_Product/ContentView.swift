//
//  ContentView.swift
//  ObservedObject_Product
//
//  Created by Brij Sundar on 03/04/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = ProductViewModel()
    var body: some View {
        NavigationStack {
            if viewModel.isLoading {
                ProgressView()
            }else{
                List(viewModel.product){ product in
                    NavigationLink(destination: ProductDetailsView(product: product, vm: viewModel)) {
                        Text(product.name)
                    }
                }
                .navigationTitle("Product")
            }
        }
        .onAppear(){
            Task{
                await viewModel.fetchProducts()
            }
        }
    }
}

#Preview {
    ContentView()
}
