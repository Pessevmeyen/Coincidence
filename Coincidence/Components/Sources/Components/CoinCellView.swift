//
//  CoinCellView.swift
//
//
//  Created by Furkan MobBook on 7.05.2024.
//

import SwiftUI

struct CoinCellView: View {
    @State var viewModel: CoinViewModel

    init(viewModel: CoinViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    CoinCellView(viewModel: .init())
}
