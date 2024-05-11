//
//  URLView.swift
//
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import SwiftUI

/// A SwiftUI view for displaying a URL link with associated metadata.
public struct URLView: View {
    /// The URL to which the link will navigate.
    public let url: URL

    /// The name or title associated with the URL.
    public let name: String

    /// The type or category associated with the URL.
    public let type: String

    /// A view representing the body of the `URLView`.
    public var body: some View {
        VStack(alignment: .center) {
            // Create a link to the provided URL
            Link(destination: url) {
                ZStack {
                    // Background rectangle with border and shadow
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(Color.black, lineWidth: 1)
                        .background(Color.clear)
                        .cornerRadius(24)
                        .frame(width: 150, height: 88, alignment: .center)
                        .background(RoundedRectangle(cornerRadius: 24).fill(Color.white).shadow(radius: 24))

                    VStack {
                        // Type label
                        Text(type.capitalized)
                            .background(Color.clear)
                            .foregroundColor(.black)
                            .font(.system(size: 14, weight: .bold, design: .default))

                        // Name or title label
                        Text(name)
                            .lineLimit(nil)
                            .background(Color.clear)
                            .foregroundColor(.black)
                            .font(.system(size: 11, weight: .medium, design: .default))
                    }
                }
            }
        }
        .frame(alignment: .center)
        .aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    URLView(url: URL(string: "www.bitcoin.com")!, name: "Telegram", type: "Telegram")
}
