//
//  who_did_itApp.swift
//  who_did_it
//
//  Created by Heelin Mistry on 2025/09/04.
//

import SwiftUI

@main
struct who_did_itApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(GameViewModel())
        }
    }
}
