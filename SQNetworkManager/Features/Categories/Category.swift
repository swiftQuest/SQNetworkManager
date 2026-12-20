//
//  Category.swift
//  SQNetworkManager
//
//  Created by Abhishek J  on 20/12/26.
//

import Foundation

struct Category: Codable, Identifiable, Hashable {
    let slug: String
    let name: String
    let url: String
    var id: String { slug }
}
