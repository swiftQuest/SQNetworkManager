//
//  CategoryView.swift
//  SQNetworkManager
//
//  Created by Abhishek J  on 20/12/26.
//

import SwiftUI

struct CategoryView: View {
    let categoryListURL = "https://dummyjson.com/products/categories"
    @State private var viewState: ViewState<[Category]> = .loading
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
                
            case .loaded(let categories):
                ScrollView{
                    VStack{
                        ForEach(categories) { category in
                            Text(category.name)
                        }
                    }
                }
            }
        }
        .navigationTitle("Categories")
        .task {
            await getCategories(from: categoryListURL)
        }
    }
    
    
    func getCategories(from urlString: String) async {
        do{
            let categories:[Category] = try await NetworkManager.shared.getData(from: urlString)
            viewState = .loaded(categories)
        }catch{
            viewState = .failed(error.localizedDescription)
        }
    }
}

#Preview {
    CategoryView()
}
