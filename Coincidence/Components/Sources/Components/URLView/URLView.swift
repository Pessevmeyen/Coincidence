//
//  URLView.swift
//
//
//  Created by Furkan MobBook on 10.05.2024.
//

import SwiftUI

public struct URLView: View {
    public let url: URL
    public let name: String
    public let type: String

    public var body: some View {
        VStack(alignment: .center) {
            Link(destination: url) {
                ZStack {
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(Color.black, lineWidth: 1)
                        .background(Color.clear)
                        .cornerRadius(24)
                        .frame(width: 150, height: 88, alignment: .center)
                        .background(RoundedRectangle(cornerRadius: 24).fill(Color.white).shadow(radius: 24))

                    VStack {
                        Text(type.capitalized)
                            .background(Color.clear)
                            .foregroundColor(.black)
                            .font(.system(size: 14, weight: .bold, design: .default))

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
