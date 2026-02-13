//
//  ContentView.swift
//  Saber
//
//  Created by naif on 11/02/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        SaberHomeView()
            .environment(\.layoutDirection, .rightToLeft)
    }
}

#Preview {
    ContentView()
        .environment(\.layoutDirection, .rightToLeft)
}
