//
//  Accusation.swift
//  who_did_it
//
//  Created by Heelin Mistry on 2025/09/20.
//

struct Accusation: Equatable {
    var suspect: Actor?
    var room: Room?
    var weapon: Weapon?

    var isComplete: Bool {
        suspect != nil && room != nil && weapon != nil
    }
}
