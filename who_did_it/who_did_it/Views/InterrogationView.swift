//
//  InterrogationView.swift
//  who_did_it
//
//  Created by Heelin Mistry on 2025/09/13.
//

import SwiftUI

struct InterrogationView: View {
    @EnvironmentObject var viewModel: GameViewModel
    
    var body: some View {
        Text("Which suspect to interrogate?")
        ZStack {
            Circle()
                .fill(Color.black.opacity(0.3))
                .frame(width: 200, height: 200)
            ForEach(Array(Actor.allCases.enumerated()), id: \.element) { index, actor in
                Circle()
                    .fill(color(for: actor))
                    .frame(width: 40, height: 40)
                    .overlay(Text(actor.rawValue.prefix(1)).foregroundColor(.white).bold())
                    .offset(y: -80) // distance from center
                    .rotationEffect(.degrees(Double(index) / Double(Actor.allCases.count) * 360))
                    .onTapGesture {
                        viewModel.interrogate = actor
                    }
                    .opacity(viewModel.roundInterrogated.contains(actor) ? 0.5 : 1)
                    .disabled(viewModel.roundInterrogated.contains(actor))
            }
        }
        Button(
            action: {
                viewModel.makeAccusation()
            },
            label: {
                Text("Make Accusation")
            }
        )
        VStack(alignment: .leading) {
            ForEach(Array(viewModel.logging.enumerated()), id: \.offset) { index, log in
                Text(log)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
    }
    
    private func color(for actor: Actor) -> Color {
        switch actor {
        case .mrMustard: return .yellow
        case .drOrchid: return .pink
        case .professorPlum: return .purple
        }
    }
}

#Preview {
    InterrogationView()
        .environmentObject(GameViewModel())
}
