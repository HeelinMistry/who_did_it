//
//  InterrogateSuspectView.swift
//  who_did_it
//
//  Created by Heelin Mistry on 2025/09/16.
//

import SwiftUI

struct InterrogateSuspectView: View {
    @EnvironmentObject var viewModel: GameViewModel
    
    var body: some View {
        Text("(\(viewModel.interrogate?.rawValue ?? "Actor"))")
            .font(.headline)
        Text("Select 2 options (1 of each):")
            .font(.title3)
        
        HStack {
            Text("Rooms:")
                .font(.headline)
            Spacer()
            Text("Weapons:")
                .font(.headline)
        }
        HStack {
            VStack(alignment: .leading) {
                ForEach(Room.allCases) {room in
                    VStack {
                        Text(room.rawValue)
                    }.frame(width: 100, height: 100)
                        .background(Color.blue)
                        .opacity((viewModel.interrogateRoom == room || viewModel.cluesFound.contains(room.rawValue)) ? 0.5 : 1)
                        .overlay {
                            if viewModel.interrogateRoom == room {
                                Image(systemName: "questionmark")
                                    .foregroundStyle(.white)
                            }
                            if viewModel.cluesFound.contains(room.rawValue) {
                                Image(systemName: "checkmark")
                                    .foregroundStyle(.green)
                            }
                        }
                        .disabled(viewModel.cluesFound.contains(room.rawValue))
                        .onTapGesture {
                            viewModel.interrogateRoom = room
                        }
                }
            }
            
            Spacer()
            VStack(alignment: .leading) {
                ForEach(Weapon.allCases) {weapon in
                    VStack {
                        Text(weapon.rawValue)
                    }.frame(width: 100, height: 100)
                        .background(Color.red)
                        .opacity ((viewModel.interrogateWeapon == weapon || viewModel.cluesFound.contains(weapon.rawValue)) ? 0.5 : 1 )
                        .overlay {
                            if viewModel.interrogateWeapon == weapon {
                                Image(systemName: "questionmark")
                                    .foregroundStyle(.white)
                            }
                            if viewModel.cluesFound.contains(weapon.rawValue) {
                                Image(systemName: "checkmark")
                                    .foregroundStyle(.green)
                            }
                        }
                        .disabled(viewModel.cluesFound.contains(weapon.rawValue))
                        .onTapGesture {
                            viewModel.interrogateWeapon = weapon
                        }
                }
                
            }
        }
        .alert(
            viewModel.interrogationOptions.isEmpty ? "No clues found" : "You found a clue",
            isPresented: $viewModel.interrogationSuccess) {
                Button("Close") {
                    viewModel.selectedSheet = nil
                    viewModel.interrogate = nil
                    if viewModel.roundInterrogated.count == Actor.allCases.count {
                        viewModel.roundInterrogated.removeAll()
                    }
                    if let clue = viewModel.interrogationOptions.first {
                        viewModel.cluesFound.append(clue)
                    }
                }
            }message: {
                if let clue = viewModel.interrogationOptions.first {
                    Text(clue)
                }
            }
    }
}

#Preview {
    InterrogateSuspectView().environmentObject(GameViewModel())
}
