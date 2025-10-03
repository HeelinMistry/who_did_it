//
//  ContentView.swift
//  who_did_it
//
//  Created by Heelin Mistry on 2025/09/04.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var viewModel: GameViewModel
    
    var body: some View {
        VStack {
            Spacer()
            InterrogationView()
            Spacer()
        }
        .sheet(item: $viewModel.selectedSheet) { phase in
            switch phase {
            case .interrogation:
                InterrogateSuspectView()
            case .accusation:
                AccuseView()
            }
        }
    }
}

#Preview {
    ContentView().environmentObject(GameViewModel())
}
