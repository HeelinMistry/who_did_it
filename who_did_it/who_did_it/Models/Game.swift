//
//  Game.swift
//  who_did_it
//
//  Created by Heelin Mistry on 2025/09/05.
//

public enum Actor: String, CaseIterable, Identifiable {
    public var id: Self { self }

    case mrMustard = "Mr. Mustard"
    case drOrchid = "Dr. Orchid"
    case professorPlum = "Professor Plum"
}

public enum Room: String, CaseIterable, Identifiable {
    public var id: Self { self }

    case kitchen = "Kitchen"
    case bedroom = "Bedroom"
    case garage = "Garage"
}

public enum Weapon: String, CaseIterable, Identifiable {
    public var id: Self { self }

    case knife = "Knife"
    case candlestick = "Candlestick"
    case spanner = "Spanner"
}

public typealias Alibi = (Actor, Room, Weapon)

public struct WhoDidIt {
    public let killer: Actor
    public let room: Room
    public let weapon: Weapon
    
    public private(set) var alibis: [Alibi] = []
    
    public init(killer: Actor = .random, room: Room = .random, weapon: Weapon = .random) {
        self.killer = killer
        self.room = room
        self.weapon = weapon
        createAlibi()
    }
    
    public func isThis(killer: Actor, weapon: Weapon, room: Room) -> Bool {
        return self.killer == killer && self.weapon == weapon && self.room == room
    }
    
    public mutating func createAlibi() {
        let remainingActors = Actor.allCases.filter { $0 != killer }
        let remainingWeapons = Weapon.allCases.filter { $0 != weapon }
        let remainingRooms = Room.allCases.filter { $0 != room }

        let combinations: [Alibi] = (0..<remainingActors.count).map { i in
            (remainingActors[i], remainingRooms[i], remainingWeapons[i])
        }
        self.alibis = combinations.shuffled()
    }
}

extension CaseIterable where AllCases: RandomAccessCollection {
    static public var random: Self { allCases.randomElement()! }
}
