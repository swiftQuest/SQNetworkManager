//
//  NetworkManager.swift
//  SQNetworkManager
//
//  Created by Abhishek J  on 20/12/26.
//

import Foundation


final class NetworkManager{
    
    static let shared = NetworkManager()
    private let session = URLSession.shared
    
    private init(){}
    
    func getData<T: Decodable>(from urlString: String) async throws -> T{
        
        guard let url = URL(string: urlString ) else{
            throw URLError(.badURL)
        }
        do{
            let (data, _) = try await session.data(from: url)
            return try JSONDecoder().decode(T.self, from: data)
        }catch{
            print(error)
            throw URLError(.badServerResponse)
        }
    }
}
