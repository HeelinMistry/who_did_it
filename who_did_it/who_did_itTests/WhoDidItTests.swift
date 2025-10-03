//
//  WhoDidItTests.swift
//  who_did_itTests
//
//  Created by Heelin Mistry on 2025/09/13.
//

import Testing
@testable import who_did_it

struct WhoDidItTests {
    
    @Test func basicInitialisation() {
        let sut = WhoDidIt()
        #expect(Actor.allCases.contains(sut.killer))
        #expect(Weapon.allCases.contains(sut.weapon))
        #expect(Room.allCases.contains(sut.room))
    }
    
    @Test func matchingValues() {
        // Given a fixed WhoDidIt crime
        let crime = WhoDidIt(
            killer: .mrMustard,
            room: .kitchen,
            weapon: .knife
        )
        
        // When we guess the exact same values
        let result = crime.isThis(killer: .mrMustard, weapon: .knife, room: .kitchen)
        
        // Then it should return true
        #expect(result, "isThis should return true when the guess matches the actual crime")
    }
    
    @Test func nonMatchingValues() {
        // Given a fixed WhoDidIt crime
        let crime = WhoDidIt(
            killer: .mrMustard,
            room: .kitchen,
            weapon: .knife
        )
        
        // When we guess with the wrong room
        let result = crime.isThis(killer: .mrMustard, weapon: .knife, room: .bedroom)
        
        // Then it should return false
        #expect(!result, "isThis should return false when the guess does not match")
    }
    
    @Test func albisForRemainingSuspects() {
        let crime = WhoDidIt()
        #expect(crime.alibis.count == Actor.allCases.count-1)
    }
}
