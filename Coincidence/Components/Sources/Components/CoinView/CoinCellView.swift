//
//  CoinCellView.swift
//
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import SwiftUI

struct CoinCellView: View {
    @State var viewModel: CoinViewModel

    init(viewModel: CoinViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        HStack {
            Image("")
            nameVStackView
            priceVStackView
        }
    }

    @ViewBuilder var nameVStackView: some View {
        VStack {
            Text(viewModel.symbol)
            Text(viewModel.name)
        }
    }

    @ViewBuilder var priceVStackView: some View {
        VStack {
            Text(viewModel.price)
            Text(viewModel.change)
                .foregroundStyle(viewModel.change.contains("-") ? .red : .green)
        }
    }
}

#Preview {
    CoinCellView(viewModel: .init(uuid: "", symbol: "", name: "", price: "", listedAt: 0, change: "", Last24HVolume: "", icon: ""))
}
