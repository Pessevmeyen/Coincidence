//
//  ChartGraph.swift
//
//
//  Created by Furkan MobBook on 10.05.2024.
//

import SwiftUI
import Charts

public struct ChartGraph: View {
    public var candleData: [ChartGraphModel]
    public var lowValue: Double
    public var highValue: Double

    public var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color.black, lineWidth: 1)
                .background(Color.clear)
                .cornerRadius(24)
                .background(RoundedRectangle(cornerRadius: 24).fill(Color.white).shadow(radius: 24))
                .padding()

            VStack {
                Chart {
                    ForEach(candleData) { item in
                        RectangleMark(
                            xStart: .value("Rect Start Width", 0),
                            xEnd: .value("Rect End Width", 24),
                            yStart: .value("Rect Start Height", item.sparkline),
                            yEnd: .value("Rect End Height", item.sparkline)
                        )
                        .opacity(0.2)


                        PointMark(
                            x: .value("X", item.time),
                            y: .value("Y", item.sparkline)
                        ).foregroundStyle(Color.orange)
                    }
                }
                .chartYScale(domain: (lowValue * 0.99)...(highValue * 1.01))
            }
            .padding(.all, 48)
            .frame(height: 400)
        }
    }
}

public struct ChartGraphModel: Identifiable {
    public init(id: String = UUID().uuidString, sparkline: Double, time: Int) {
        self.id = id
        self.sparkline = sparkline
        self.time = time
    }

    public var id = UUID().uuidString
    public let sparkline: Double
    public let time: Int
}

#Preview {
    ChartGraph(
        candleData: [.init(sparkline: 0, time: 0)],
        lowValue: 0,
        highValue: 0
    )
}
