//
//  MousePetApp.swift
//  MousePet
//
//  Created by BBangMandu on 6/30/26.
//

import SwiftUI

@main
struct MousePetApp: App {

    let characterWindow: CharacterWindow
    let controller: CharacterController

    init() {
        let window = CharacterWindow()

        characterWindow = window
        controller = CharacterController(window: window)
    }

    var body: some Scene {
        Settings {
            EmptyView()
        }
    }
}
