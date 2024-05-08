//
//  ResizableAsyncImage.swift
//
//
//  Created by Furkan MobBook on 8.05.2024.
//

import SwiftUI

public struct ResizableAsyncImage: View {
    var url: URL

    public var body: some View {
        GeometryReader { geometry in
            AsyncImage(url: url) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: geometry.size.width, height: geometry.size.height)
                case .failure:
                    Image(systemName: "exclamationmark.triangle")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: geometry.size.width, height: geometry.size.height)
                @unknown default:
                    EmptyView()
                }
            }
        }
    }
}

#Preview {
    ResizableAsyncImage(url: URL(string: "")!)
}
