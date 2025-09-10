//
//  DataFetcher.swift
//  PokeDex
//
//  Created by radhika sharma on 9/9/25.
//
import Combine
import Foundation

enum Environment {
    case production
    case staging
    case development
    
    var baseURL: String {
        switch self {
        case .production:
            return "https://pokeapi.co/api/v2/pokemon"
        case .staging:
            return "https://pokeapi.co/api/v2/pokemon"
        case .development:
            return "https://pokeapi.co/api/v2/pokemon"
        }
    }
}

class DataFetcher {
    let environment: Environment
    
    init(environment: Environment = .production) {
        self.environment = environment
    }
    
    func fetchPokemonList(limit: Int, offset: Int) async throws -> PokemonListResponse? {
        
        let urlString = "\(environment.baseURL)?limit=\(limit)&offset=\(offset)"
        guard let url = URL(string: urlString) else {
            fatalError("Invalid URL: \(urlString)")
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
       
        let listResponse = try JSONDecoder().decode(PokemonListResponse.self, from: data)
        return listResponse
    }
    
    func fetchPokemonDetails(for listResponse: PokemonListResponse?) async throws -> [PokemonDetail] {
        var details: [PokemonDetail] = []
        guard let listResponse else {
            return details
        }
        try await withThrowingTaskGroup(of: PokemonDetail.self) { group in
            for item in listResponse.results {
                group.addTask {
                    let (data, _) = try await URLSession.shared.data(from: URL(string: item.url)!)
                    return try JSONDecoder().decode(PokemonDetail.self, from: data)
                }
            }
            
            for try await detail in group {
                details.append(detail)
            }
        }
        return details
    }
}
