//
//  Ingredient.swift
//  SwiftBites
//
//  Created by Brian Surface on 12/24/26.
//

import Foundation
import SwiftData

@Model
final class Ingredient: Identifiable, Hashable, Codable {
    var id: UUID
    var name: String

    init(id: UUID = UUID(), name: String = "") {
      self.id = id
      self.name = name
    }

    
    enum CodingKeys: String, CodingKey {
        case id
        case name
    }

    convenience init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let id = try container.decode(UUID.self, forKey: .id)
        let name = try container.decode(String.self, forKey: .name)
        self.init(id: id, name: name)
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(name, forKey: .name)
    }
}
