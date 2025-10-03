//
//  AccuseView.swift
//  who_did_it
//
//  Created by Heelin Mistry on 2025/09/16.
//

import SwiftUI

struct AccuseView: View {
    @EnvironmentObject var viewModel: GameViewModel
    
    var body: some View {
        VStack {
            Text("Select killer:")
                .font(.title3)
            HStack {
                ForEach(Actor.allCases) {actor in
                    VStack {
                        Text(actor.rawValue)
                    }.frame(width: 100, height: 100)
                        .background(Color.yellow)
                        .opacity(viewModel.accusation.suspect == actor ? 1 : 0.5)
                        .onTapGesture(perform: {
                            viewModel.accusation.suspect = actor
                        })
                }
            }
            
            Text("Select room:")
                .font(.title3)
            HStack {
                ForEach(Room.allCases) {room in
                    VStack {
                        Text(room.rawValue)
                    }.frame(width: 100, height: 100)
                        .background(Color.blue)
                        .opacity(viewModel.accusation.room == room ? 1 : 0.5)
                        .onTapGesture(perform: {
                            viewModel.accusation.room = room
                        })
                }
            }
            
            Text("Select weapon:")
                .font(.title3)
            HStack {
                ForEach(Weapon.allCases) {weapon in
                    VStack {
                        Text(weapon.rawValue)
                    }.frame(width: 100, height: 100)
                        .background(Color.red)
                        .opacity(viewModel.accusation.weapon == weapon ? 1 : 0.5)
                        .onTapGesture(perform: {
                            viewModel.accusation.weapon = weapon
                        })
                }
            }
        }
        .alert("Game Over", isPresented: $viewModel.showResults)  {
            Button("Start a new game") {
                viewModel.resetGame()
            }
        } message: {
            if let gameWon = viewModel.gameWon {
                Text(gameWon ? "You win, the killer was identified!" : "You lose, an innocent person was accused!")
            }
        }
    }
}


#Preview {
    AccuseView().environmentObject(GameViewModel())
}
