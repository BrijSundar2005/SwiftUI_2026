//
//  Untitled.swift
//  ObservedObject_Product
//
//  Created by Brij Sundar on 03/04/26.
//

struct Product: Identifiable, Decodable {
    let id: Int
    let name: String
    let price: Double
}
