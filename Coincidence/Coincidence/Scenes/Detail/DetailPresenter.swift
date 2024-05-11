//
//  DetailPresenter.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 8.05.2024.
//

import Foundation
import Components

protocol DetailPresentationLogic: AnyObject {
    func presentCoinDetail(response: Detail.Fetch.Response)
    func presentWarning(response: Detail.Warning.Response)
}

final class DetailPresenter: DetailPresentationLogic {
    
    weak var viewController: DetailDisplayLogic?
    
    func presentCoinDetail(response: Detail.Fetch.Response) {
        let coin = response.model.coin
        let change = ((coin?.change).stringValue + "%")
        let changeAsAmount = Double().calculateChange(currentPrice: coin?.price ?? "", change: coin?.change ?? "")
        let detailChange = "\(change) (\(String(changeAsAmount).formatAsCurrency().stringValue))"
        let sparkLine = coin?.sparkline?.compactMap { Double($0 ?? "") } ?? []
        let allTimeHigh = coin?.allTimeHigh
        let allTheTimeHighTimeInterval = TimeInterval((allTimeHigh?.timestamp).intValue)

        let viewModel = DetailViewModel(
            uuid: (coin?.uuid).stringValue,
            symbol: (coin?.symbol).stringValue,
            name: (coin?.name).stringValue,
            price: (coin?.price?.formatAsCurrency()).stringValue,
            listedAt: (coin?.listedAt).intValue,
            change: detailChange,
            last24HVolume: (coin?.the24HVolume).stringValue,
            sparkline: coin?.sparkline?.compactMap { Double($0 ?? "") } ?? [],
            description: (coin?.description).stringValue,
            highValue: sparkLine.sorted().last.doubleValue,
            lowValue: sparkLine.sorted().first.doubleValue,
            rank: (coin?.rank).intValue,
            icon: (coin?.iconURL).stringValue,
            links: coin?.links ?? [],
            hours: generateHourArray(),
            allTimeHighPrice: (allTimeHigh?.price?.formatAsCurrency()).stringValue,
            allTimeHighDate: Date(timeIntervalSince1970: allTheTimeHighTimeInterval).string()
        )

        var candleDataArray: [ChartGraphModel] = []
        for i in 0..<sparkLine.count {
            let candleData = ChartGraphModel(sparkline: sparkLine[i], time: i)
            candleDataArray.append(candleData)
        }

        viewController?.displayUIElements(
            viewModel: .init(
                title: (coin?.symbol).stringValue,
                viewModel: viewModel,
                candleData: candleDataArray
            )
        )
    }

    func presentWarning(response: Detail.Warning.Response) {
        viewController?.displayWarning(errorModel: .init(message: response.message))
    }
}

extension DetailPresenter {
    func generateHourArray() -> [String] {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "HH:mm"
        var hourArray: [String] = []

        // Şu anki saat bilgisini al
        let currentDate = Date()

        // Başlangıç saatini belirle
        var dateComponent = DateComponents()
        dateComponent.hour = -24
        guard let startDate = Calendar.current.date(byAdding: dateComponent, to: currentDate) else {
            return hourArray
        }

        // Başlangıç saatinden 24 saat öncesine kadar saatleri ekleyerek dizi oluştur
        var currentDateForLoop = startDate
        while currentDateForLoop <= currentDate {
            let hourString = dateFormatter.string(from: currentDateForLoop)
            hourArray.append(hourString)

            currentDateForLoop = Calendar.current.date(byAdding: .hour, value: 1, to: currentDateForLoop) ?? currentDateForLoop
        }

        return hourArray
    }
}
