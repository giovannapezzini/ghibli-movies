//
//  FilmsView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/05.
//

import SwiftUI

struct FilmsView: View {
    let filmsViewModel: FilmsViewModel

    var body: some View {
        Text("Films")
    }
}

#Preview {
    FilmsView(filmsViewModel: .init(service: MockGhibliService()))
}
