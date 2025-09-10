//
//  PokemonViewModel.swift
//  PokeDex
//
//  Created by radhika sharma on 9/10/25.
//

import Combine
import Foundation
@MainActor
class PokemonViewModel: ObservableObject {
    @Published var pokemonList: PokemonListResponse? = nil
    @Published var pokemons: [PokemonDetail] = []
    
    private let dataFetcher: DataFetcher
    init() {
        self.dataFetcher = DataFetcher()
    }
    
    func getPokemonList() {
        Task { [weak self] in
            guard let self else {
                return
            }
            do {
                self.pokemonList = try await self.dataFetcher.fetchPokemonList(limit: 20, offset: 0)
                self.getPokemonDetails()
                
            } catch {
                print("Failed to fetch Pokemon list error = \(error.localizedDescription)")
            }
        }
    }
    
    func getPokemonDetails() {
        Task { [weak self] in
            guard let self else {
                return
            }
            do {
                self.pokemons = try await self.dataFetcher.fetchPokemonDetails(for: self.pokemonList)
            } catch {
                print("Failed to fetch Pokemon details error = \(error.localizedDescription)")
            }
        }
    }
}

