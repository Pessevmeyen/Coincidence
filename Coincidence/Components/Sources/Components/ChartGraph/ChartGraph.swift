//
//  ChartGraph.swift
//
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import SwiftUI
import Charts

/// A SwiftUI view for displaying a chart graph with candle data.
public struct ChartGraph: View {
    /// An array of `ChartGraphModel` representing the candle data.
    public var candleData: [ChartGraphModel]

    /// The lowest value of the chart's y-axis.
    public var lowValue: Double

    /// The highest value of the chart's y-axis.
    public var highValue: Double

    /// A view representing the body of the `ChartGraph`.
    public var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color.black, lineWidth: 1)
                .background(Color.clear)
                .cornerRadius(24)
                .background(RoundedRectangle(cornerRadius: 24).fill(Color.white).shadow(radius: 24))
                .padding()

            VStack {
                // Display the chart using the Chart view
                Chart {
                    // Iterate over the candle data and create chart elements for each item
                    ForEach(candleData) { item in
                        // Display a rectangle mark representing the candle data
                        RectangleMark(
                            xStart: .value("Rect Start Width", 0),
                            xEnd: .value("Rect End Width", 24),
                            yStart: .value("Rect Start Height", item.sparkline),
                            yEnd: .value("Rect End Height", item.sparkline)
                        )
                        .opacity(0.2)

                        // Display a point mark representing the candle data
                        PointMark(
                            x: .value("X", item.time),
                            y: .value("Y", item.sparkline)
                        ).foregroundStyle(Color.orange)
                    }
                }
                // Set the y-axis scale of the chart
                .chartYScale(domain: (lowValue * 0.99)...(highValue * 1.01))
            }
            .padding(.all, 48)
            .frame(height: 400)
        }
    }
}

#Preview {
    ChartGraph(
        candleData: [.init(sparkline: 0, time: 0)],
        lowValue: 0,
        highValue: 0
    )
}
