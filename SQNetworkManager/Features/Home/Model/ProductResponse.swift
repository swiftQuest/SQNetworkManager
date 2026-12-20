//
//  ProductResponse.swift
//  SQNetworkManager
//
//  Created by Abhishek J  on 20/12/26.
//

import Foundation

import Foundation

// MARK: - Root Response
struct ProductResponse: Codable {
    let skip: Int
    let limit: Int
    let total: Int
    let products: [Product]
}

// MARK: - Product
struct Product: Codable, Identifiable {
    let id: Int
    let title: String
    let description: String
    let category: String
    let price: Double
    let discountPercentage: Double
    let rating: Double
    let stock: Int
    let tags: [String]
    let brand: String? // Optional: DummyJSON omits `brand` on generic items (e.g., groceries)
    let sku: String
    let weight: Int
    let dimensions: Dimensions
    let warrantyInformation: String
    let shippingInformation: String
    let availabilityStatus: String
    let reviews: [Review]
    let returnPolicy: String
    let minimumOrderQuantity: Int
    let meta: Meta
    let thumbnail: String
    let images: [String]
}

// MARK: - Dimensions
struct Dimensions: Codable {
    let width: Double
    let height: Double
    let depth: Double
}

// MARK: - Review
struct Review: Codable {
    let rating: Int
    let comment: String
    let date: String
    let reviewerName: String
    let reviewerEmail: String
}

// MARK: - Meta
struct Meta: Codable {
    let createdAt: String
    let updatedAt: String
    let barcode: String
    let qrCode: String
}
