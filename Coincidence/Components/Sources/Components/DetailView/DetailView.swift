//
//  SwiftUIView.swift
//  
//
//  Created by Furkan Eruçar on 8.05.2024.
//

import SwiftUI

public struct DetailView: View {
    public init(viewModel: DetailViewModel, candleData: [ChartGraphModel]) {
        self.viewModel = viewModel
        self.candleData = candleData
    }

    public var viewModel: DetailViewModel
    public var candleData: [ChartGraphModel]

    private var maxData: Double {
        return viewModel.sparkline.max() ?? 1
    }

    public var body: some View {
        ScrollView {
            VStack {
                coinNameView
                pricesView
                infoView
                last24HourChangeView
                last24HourGraphView
                linksView
                descriptionView
            }
        }
    }

    @ViewBuilder private var coinNameView: some View {
        HStack {
            let url = URL(string: viewModel.icon)!
            ResizableAsyncImage(url: url)
                .frame(width: 24, height: 24)
            Text(viewModel.name)
                .font(.system(size: 20, weight: .medium, design: .default))
            Spacer()
        }
        .padding([.top, .leading], 24)
    }

    @ViewBuilder private var pricesView: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color.black, lineWidth: 1)
                .background(Color.clear)
                .cornerRadius(24)
                .background(RoundedRectangle(cornerRadius: 24)
                .fill(Color.white)
                .shadow(radius: 24))
                .padding([.leading, .trailing], 12)
                .frame(height: 100)

            HStack {
                currentPriceVStack
                Spacer()
                highLowVStack
            }
            .padding([.top, .leading, .trailing], 12)
        }
    }

    @ViewBuilder private var currentPriceVStack: some View {
        VStack(alignment: .leading) {
            Text("Current Price")
                .foregroundColor(Color.black)
                .font(.system(size: 18, weight: .bold, design: .default))
            Text(viewModel.price)
                .foregroundColor(Color.black)
                .font(.system(size: 18, weight: .regular, design: .default))
            Text(viewModel.change)
                .foregroundColor(viewModel.change.contains("-") ? .red : .green)
                .font(.system(size: 12, weight: .medium, design: .default))
        }
        .padding(.leading, 12)
    }

    @ViewBuilder private var highLowVStack: some View {
        VStack(alignment: .trailing) {
            Text("High: \(String(viewModel.highValue).formatAsCurrency().stringValue)")
                .foregroundColor(Color.green)
                .font(.system(size: 16, weight: .medium, design: .default))
            Text("Low: \(String(viewModel.lowValue).formatAsCurrency().stringValue)")
                .font(.system(size: 16, weight: .medium, design: .default))
                .foregroundStyle(.red)
        }
        .padding(.trailing, 12)
    }

    @ViewBuilder var infoView: some View {
        HStack {
            Text("Rank")
                .foregroundStyle(Color.gray)
                .font(.system(size: 20, weight: .medium, design: .default))
            Spacer()
            Text("No: \(String(viewModel.rank))")
                .font(.system(size: 20, weight: .medium, design: .default))
        }
        .padding([.leading, .trailing], 24)
        .padding(.top, 4)

        HStack {
            Text("All Time High Price")
                .foregroundStyle(Color.gray)
                .font(.system(size: 20, weight: .medium, design: .default))
            Spacer()
            Text(viewModel.allTimeHighPrice)
                .font(.system(size: 20, weight: .medium, design: .default))
        }
        .padding([.leading, .trailing], 24)
        .padding(.top, 4)

        HStack {
            Text("All Time High Date")
                .foregroundStyle(Color.gray)
                .font(.system(size: 20, weight: .medium, design: .default))
            Spacer()
            Text(viewModel.allTimeHighDate)
                .font(.system(size: 20, weight: .medium, design: .default))
        }
        .padding([.leading, .trailing], 24)
        .padding(.top, 4)
    }

    @ViewBuilder var last24HourChangeView: some View {
        HStack {
            Text("Last 24 Hour Change")
                .foregroundStyle(Color.black)
                .font(.system(size: 20, weight: .medium, design: .default))
            Spacer()
        }
        .padding()

        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color.black, lineWidth: 1)
                .background(Color.clear)
                .cornerRadius(24)
                .background(RoundedRectangle(cornerRadius: 24).fill(Color.white).shadow(radius: 24))
                .padding()

            VStack {
                ForEach((0..<viewModel.sparkline.count).reversed(), id: \.self) { index in
                    HStack {
                        Text(viewModel.hours[index])
                            .font(.system(size: 14, weight: .medium, design: .default))
                        Spacer()
                        Text(String(viewModel.sparkline.reversed()[index]).formatAsCurrency().stringValue)
                            .font(.system(size: 14, weight: .medium, design: .default))
                    }
                    .padding([.leading, .trailing], 24)
                    .padding([.top, .bottom], 6)

                    RoundedRectangle(cornerRadius: 0)
                        .frame(width: UIScreen.main.bounds.width * 0.75 , height: 1)
                        .background(.black)
                }
            }
            .padding()
        }
    }

    @ViewBuilder var last24HourGraphView: some View {
        HStack {
            Text("Last 24 Hour Graph")
                .foregroundStyle(Color.black)
                .font(.system(size: 20, weight: .medium, design: .default))
            Spacer()
        }
        .padding()

        ChartGraph(
            candleData: candleData,
            lowValue: viewModel.lowValue,
            highValue: viewModel.highValue,
            color: viewModel.color
        )

        HStack {
            Text("Links")
                .frame(alignment: .leading)
                .font(.system(size: 24, weight: .medium, design: .default))
            Spacer()
        }
        .padding([.top, .leading], 24)
    }

    @ViewBuilder var linksView: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
            ForEach(viewModel.links, id: \.self) { item in
                URLView(
                    url: URL(string: item.url.stringValue)!,
                    name: item.name.stringValue,
                    type: item.type.stringValue
                )
            }
        }
        .padding()
    }

    @ViewBuilder var descriptionView: some View {
        HStack {
            Text("Description")
                .frame(alignment: .leading)
                .font(.system(size: 24, weight: .medium, design: .default))
            Spacer()
        }
        .padding([.top, .leading, .bottom], 24)

        Text(viewModel.description)
            .foregroundColor(Color.black)
            .font(.system(size: 14, weight: .medium, design: .default))
            .padding([.leading, .trailing], 24)
            .fixedSize(horizontal: false, vertical: true)
            .multilineTextAlignment(.center)
            .frame(width: UIScreen.main.bounds.width - 24, alignment: .center)
            .background(RoundedRectangle(cornerRadius: 24).fill(Color.white).shadow(radius: 24))
    }
}

#Preview {
    DetailView(
        viewModel: .init(
            uuid: "",
            symbol: "",
            name: "",
            price: "",
            listedAt: .zero,
            change: "",
            last24HVolume: "",
            sparkline: [],
            description: "",
            highValue: .zero,
            lowValue: .zero,
            rank: .zero,
            icon: "",
            links: [],
            hours: [],
            allTimeHighPrice: "",
            allTimeHighDate: "",
            color: ""
        ),
        candleData: []
    )
}
