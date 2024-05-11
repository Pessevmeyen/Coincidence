//
//  ResizableAsyncImage.swift
//
//
//  Created by Furkan Eruçar on 8.05.2024.
//

import SwiftUI

/// A SwiftUI view for displaying asynchronously loaded images that can be resized based on the geometry of its container.
public struct ResizableAsyncImage: View {
    /// The URL of the image to be loaded asynchronously.
    var url: URL

    /// A view representing the body of the `ResizableAsyncImage`.
    public var body: some View {
        GeometryReader { geometry in
            AsyncImage(url: url) { phase in
                // Handle different loading phases of the image
                switch phase {
                case .empty:
                    // Show a ProgressView while the image is loading
                    ProgressView()
                case .success(let image):
                    // Show the successfully loaded image, resizable and fitted to the available space
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: geometry.size.width, height: geometry.size.height)
                case .failure:
                    // Show an error image if the image fails to load
                    Image(systemName: "exclamationmark.triangle")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: geometry.size.width, height: geometry.size.height)
                @unknown default:
                    // Handle unknown loading phases
                    EmptyView()
                }
            }
        }
    }
}

#Preview {
    ResizableAsyncImage(url: URL(string: "")!)
}
