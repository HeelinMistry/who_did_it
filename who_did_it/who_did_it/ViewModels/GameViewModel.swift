//
//  GameViewModel.swift
//  who_did_it
//
//  Created by Heelin Mistry on 2025/09/05.
//

import Foundation
import SwiftUI

enum GamePhase: Identifiable {
    public var id: Self { self }
    case interrogation
    case accusation
}

class GameViewModel: ObservableObject {
    @Published var selectedSheet: GamePhase?
    @Published var phase: GamePhase = .interrogation
    @Published var showResults: Bool = false
    @Published var interrogationSuccess: Bool = false
    @Published var accusation = Accusation() {
        didSet { canCheckAccusation() }
    }
    
    @Published var gameWon: Bool? {
        didSet {
            if gameWon != nil {
                self.showResults = true
            } else {
                self.showResults = false
            }
        }
    }
    @Published var interrogate: Actor? {
        didSet {
            guard interrogate != nil else { return }
            interrogateRoom = nil
            interrogateWeapon = nil
            selectedSheet = .interrogation
            print(game.alibis)
        }
    }
    
    @Published var interrogateRoom: Room? {
        didSet {
            guard interrogateRoom != nil else { return }
            performInterrogation()
        }
    }
    @Published var interrogateWeapon: Weapon?{
        didSet {
            guard interrogateWeapon != nil else { return }
            performInterrogation()
        }
    }
    @Published var interrogationOptions: [String] = []
    @Published var roundInterrogated: [Actor] = [] {
        didSet {
            if let interrogate {
                interrogationSuccess = roundInterrogated.contains(interrogate)
            }
        }
    }
    @Published var cluesFound: [String] = []
    @Published var logging: [String] = []
    
    private var game: WhoDidIt = .init()
    
    func makeAccusation() {
        selectedSheet = .accusation
    }
    
    func resetGame() {
        phase = .interrogation
        selectedSheet = nil
        interrogate = nil
        showResults = false
        accusation = Accusation()
        interrogationOptions.removeAll()
        cluesFound.removeAll()
        roundInterrogated.removeAll()
        game = .init()
    }
    
    private func canCheckAccusation() {
        if accusation.isComplete,
           let suspect = accusation.suspect,
           let room = accusation.room,
           let weapon = accusation.weapon {
            if (game.killer == suspect && game.weapon == weapon && game.room == room) {
                gameWon = true
            } else {
                gameWon = false
            }
        } else {
            gameWon = nil
        }
    }
    
    private func performInterrogation() {
        if let room = interrogateRoom,
           let weapon = interrogateWeapon,
           let interrogate {
            interrogationOptions = []
            logging.append("Interogating: \(interrogate)")
            if let alibi = game.alibis.filter({$0.0 == interrogate}).first {
                if alibi.1 == room {
                    interrogationOptions.append(alibi.1.rawValue)
                }
                if alibi.2 == weapon {
                    interrogationOptions.append(alibi.2.rawValue)
                }
            }
            if interrogationOptions.count == 2,
               let random = interrogationOptions.indices.randomElement() {
                interrogationOptions.remove(at: random)
            }
            if interrogationOptions.isEmpty {
                logging.append("No information gathered")
            } else {
                logging.append("found clue: \(interrogationOptions.last ?? "")")
            }
            roundInterrogated.append(interrogate)
        }
    }
}
