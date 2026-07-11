import SwiftUI

struct CharacterView: View {

    var body: some View {
        Image("character_idle")
            .resizable()
            .scaledToFit()
            .frame(width: 40, height: 40)
    }
}
