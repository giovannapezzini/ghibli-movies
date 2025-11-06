//
//  SearchView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/05.
//

import SwiftUI

struct SearchView: View {
    @State private var text: String = ""

    var body: some View {
        NavigationStack {
            Text("Search")
                .searchable(text: $text)
        }
    }
}

#Preview {
    SearchView()
}
