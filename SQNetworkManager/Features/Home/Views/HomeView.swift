//
//  ContentView.swift
//  SQNetworkManager
//
//  Created by Abhishek J  on 19/12/26.
//

import SwiftUI

struct HomeView: View {
    let urlString = "https://dummyjson.com/products?limit=1"
    @State private var viewState: ViewState<[Product]> = .loading
    
    var body: some View {
        Group{
            switch viewState {
            case .loading:
                VStack{
                    ProgressView {
                        Text("Loading")
                    }
                }
                
            case .failed(let message):
                ContentUnavailableView(message, systemImage: "exclamationmark.triangle.fill")
                
            case .loaded(let products):
                ScrollView{
                    VStack{
                        ForEach(products) { product in
                            Text(product.title)
                        }
                    }
                }
            }
        }
        .navigationTitle("Products")
        .task {
            await getProducts(from: urlString)
        }
        .padding()
    }
    
    func getProducts(from urlString: String) async {
        
        viewState = .loading
        guard let url = URL(string: urlString ) else{
            viewState = .failed("Invalid URL.")
            return
        }
        
        do{
            let (data, _) = try await URLSession.shared.data(from: url)
            
            let productResponse = try JSONDecoder().decode(ProductResponse.self, from: data)
            viewState = .loaded(productResponse.products)
            
            
        }catch{
            print(error)
            viewState = .failed(error.localizedDescription)
            
        }
    }
}

enum ViewState<T>{
    case loading, failed(String), loaded(T)
}

#Preview {
    NavigationStack{
        HomeView()
    }
}
