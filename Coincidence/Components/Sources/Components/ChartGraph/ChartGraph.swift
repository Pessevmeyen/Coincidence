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

    /// The color value of the chart's values.
    public var color: String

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

                        // Display a line mark representing the candle data
                        LineMark(
                            x: .value("X", item.time),
                            y: .value("Y", item.sparkline)
                        ).foregroundStyle(Color(hex: color))
                    }
                }
                // Set the y-axis scale of the chart
                .chartYScale(domain: (lowValue * 0.995)...(highValue * 1.005))
            }
            .padding(.all, 48)
            .frame(height: 400)
        }
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

#Preview {
    ChartGraph(
        candleData: [.init(sparkline: 0, time: 0)],
        lowValue: 0,
        highValue: 0,
        color: ""
    )
}
