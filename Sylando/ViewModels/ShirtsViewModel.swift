//
//  ShirtsViewModel.swift
//  Sylando
//
//  Created by Denys Ilchenko on 28.04.25.
//

import Foundation

@MainActor
class ShirtsViewModel: ObservableObject {
    @Published var selectedShirt: Shirt?
    @Published var title: String = ""
    @Published var size: Size = .allCases.first!
    @Published var price: Double = 0
    @Published var userAddedSchirts: [Shirt] = []
    @Published var quote: String = ""
    private let quoteRepoitory: QuoteRepository
    init(quoterepoitory: QuoteRepository = RemoteQuoteRepository()) {
        self.quoteRepoitory = quoterepoitory
    }
    
    @Published var shirts: [Shirt] = [
        Shirt(title: "Classic T-shirt", price: 19.99, size:.m),
        Shirt(title: "Black T-shirt", price: 24.99, size: .l),
        Shirt(title: "Graphic T-shirt", price: 30.50, size: .s)
    ]
     
    @Published var quotes: [Quote] = []
    
   func fetchQuotes()  {
        Task {
           do {
               quotes = try await quoteRepoitory.getQuteFromAPI()
           } catch let error as HTTPError {
               print("Failed to fetch quotes: \(error.message)")
           } catch {
               print(error)
           }
       }
    }
    
    func deleteShirt(_shirt: Shirt){
        if let index = shirts.firstIndex(where: {$0.id == _shirt.id}){
            shirts.remove(at: index)
        }
    }
    func addShirt(){
        guard !title.isEmpty, price > 0 else { return }
        let newShirt = Shirt(title: title,price: price,size: size,quote: quotes.first)
                shirts.append(newShirt)
                title = ""
                price = 0
                size = .allCases.first!
                quotes = []
        }
    func selectShirt(_ shirt: Shirt){
        selectedShirt = shirt
    }
}
