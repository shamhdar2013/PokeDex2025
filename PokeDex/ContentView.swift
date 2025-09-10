//
//  ContentView.swift
//  PokeDex
//
//  Created by radhika sharma on 9/9/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @StateObject private var viewModel = PokemonViewModel()
    var body: some View {
        NavigationView {
            List {
                ForEach(viewModel.pokemons) { pokemon in
                    HStack {
                        if let sprite = pokemon.sprites?.front,
                           let url = URL(string: sprite) {
                            AsyncImage(url: url) { image in
                                image.resizable()
                                    .frame(width: 120, height: 120)
                                    .clipShape(Circle())
                                    .shadow(radius: 5)
                            } placeholder: {
                                ProgressView()
                            }
                        }
                        VStack {
                            Text(pokemon.name?.capitalized ?? "Pokemon")
                            Text("Height: \(pokemon.height ?? 0) cm")
                            Text("Weight: \(pokemon.weight ?? 0) kg")
                        }
                        .padding()
                        .border(Color.red, width: 1.0)
                    }
                    }
                }
            }
        .navigationBarTitle("PokeDex")
        .onAppear {
            viewModel.getPokemonList()
        }
    }
}

#Preview {
    ContentView()
}
