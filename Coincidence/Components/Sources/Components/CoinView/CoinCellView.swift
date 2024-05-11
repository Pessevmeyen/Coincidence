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
            coinIconView
            nameVStackView
            Spacer()
            priceVStackView
        }
        .frame(height: 48)
    }

    @ViewBuilder private var coinIconView: some View {
        let url = URL(string: viewModel.icon)!
        ResizableAsyncImage(url: url)
            .frame(width: 20, height: 20)
    }

    @ViewBuilder private var nameVStackView: some View {
        VStack(alignment: .leading) {
            Text(viewModel.symbol)
                .foregroundColor(Color.gray)
                .font(.system(size: 18, weight: .regular, design: .default))
            Text(viewModel.name)
                .foregroundColor(Color.black)
                .font(.system(size: 16, weight: .medium, design: .default))
        }
        .frame(alignment: .leading)
        .padding(.leading, 12)
    }

    @ViewBuilder private var priceVStackView: some View {
        VStack(alignment: .trailing) {
            Text(viewModel.price)
                .foregroundColor(Color.black)
                .font(.system(size: 20, weight: .medium, design: .default))
            Text(viewModel.change)
                .font(.system(size: 14, weight: .medium, design: .default))
                .foregroundStyle(viewModel.change.contains("-") ? .red : .green)
        }
        .frame(alignment: .trailing)
    }
}

#Preview {
    CoinCellView(
        viewModel: .init(
            uuid: "",
            symbol: "", 
            name: "",
            price: "", 
            listedAt: 0,
            change: "",
            last24HVolume: "",
            icon: "",
            sparkline: []
        )
    )
}
