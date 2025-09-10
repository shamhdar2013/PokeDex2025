//
//  Pokemon.swift
//  PokeDex
//
//  Created by radhika sharma on 9/9/25.
//

struct PokemonDetail: Codable, Identifiable {
    var id: Int
    var name: String?
    var height: Int?
    var weight: Int?
    var sprites: Sprites?
}

struct PokemonListItem: Codable, Identifiable {
    var name: String
    var url: String
    var id: String {
        name
    }
}

struct PokemonListResponse: Codable {
    var results: [PokemonListItem]
}

struct Species: Codable {
    var name: String?
    var url: String?
}

struct Ability: Codable {
    var name: String?
    var url: String?
}

struct Sprites: Codable {
    
    var front: String?
    var back: String?
    
    enum CodingKeys: String, CodingKey {
        case front = "front_default"
        case back = "back_default"
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.front = try container.decodeIfPresent(String.self, forKey: .front)
        self.back = try container.decodeIfPresent(String.self, forKey: .back)
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(front, forKey: .front)
        try container.encodeIfPresent(back, forKey: .back)
    }
}
