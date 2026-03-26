//
//  PlayerHeadshotSmallView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 13.01.2026.
//

import Kingfisher
import SwiftUI

struct PlayerHeadshotSmallView: View {
    let url: URL?

    var body: some View {
        KFImage(url)
            .resizable()
//            .roundCorner(
//                radius: .widthFraction(0.5),
//                roundingCorners: [.topLeft, .bottomRight]
//            )
//            .aspectRatio(contentMode: .fit)
            .serialize(as: .PNG)
            .loadDiskFileSynchronously()
            .cacheMemoryOnly()
            .fade(duration: 0.25)
            .onSuccess { result in
                print("Image loaded from cache: \(result.cacheType)")
            }
            .onFailure { error in
                print("Error: \(error)")
            }
            .aspectRatio(contentMode: .fit)
            .frame(width: 36, height: 36)
    }
}

struct PlayerHeadshotMediumView: View {
    let url: URL?

    var body: some View {
        KFImage(url)
            .resizable()
//            .roundCorner(
//                radius: .widthFraction(0.5),
//                roundingCorners: [.topLeft, .bottomRight]
//            )
//            .aspectRatio(contentMode: .fit)
            .serialize(as: .PNG)
            .loadDiskFileSynchronously()
            .cacheMemoryOnly()
            .fade(duration: 0.25)
            .onSuccess { result in
                print("Image loaded from cache: \(result.cacheType)")
            }
            .onFailure { error in
                print("Error: \(error)")
            }
            .aspectRatio(contentMode: .fill)
            .frame(width: 45, height: 45)
    }
}

struct PlayerHeadshotLargeView: View {
    let url: URL?

    var body: some View {
        KFImage(url)
            .resizable()
//            .roundCorner(
//                radius: .widthFraction(0.5),
//                roundingCorners: [.topLeft, .bottomRight]
//            )
//            .aspectRatio(contentMode: .fit)
            .serialize(as: .PNG)
            .loadDiskFileSynchronously()
            .cacheMemoryOnly()
            .fade(duration: 0.25)
            .onSuccess { result in
                print("Image loaded from cache: \(result.cacheType)")
            }
            .onFailure { error in
                print("Error: \(error)")
            }
            .aspectRatio(contentMode: .fill)
            .frame(width: 128, height: 128)
    }
}


struct TeamLogoMediumView: View {
    let url: URL?

    var body: some View {
        KFImage(url)
            .resizable()
//            .roundCorner(
//                radius: .widthFraction(0.5),
//                roundingCorners: [.topLeft, .bottomRight]
//            )
//            .aspectRatio(contentMode: .fit)
            .serialize(as: .PNG)
            .loadDiskFileSynchronously()
            .cacheMemoryOnly()
            .fade(duration: 0.25)
            .onSuccess { result in
                print("Image loaded from cache: \(result.cacheType)")
            }
            .onFailure { error in
                print("Error: \(error)")
            }
            .aspectRatio(contentMode: .fit)
            .frame(width: 64, height: 64)
    }
}

struct TeamLogoLargeView: View {
    let url: URL?

    var body: some View {
        KFImage(url)
            .resizable()
//            .roundCorner(
//                radius: .widthFraction(0.5),
//                roundingCorners: [.topLeft, .bottomRight]
//            )
//            .aspectRatio(contentMode: .fit)
            .serialize(as: .PNG)
            .loadDiskFileSynchronously()
            .cacheMemoryOnly()
            .fade(duration: 0.25)
            .onSuccess { result in
                print("Image loaded from cache: \(result.cacheType)")
            }
            .onFailure { error in
                print("Error: \(error)")
            }
            .aspectRatio(contentMode: .fit)
            .frame(width: 96, height: 96)
    }
}


struct TeamLogoSmallView: View {
    let url: URL?

    var body: some View {
        KFImage(url)
            .resizable()
//            .roundCorner(
//                radius: .widthFraction(0.5),
//                roundingCorners: [.topLeft, .bottomRight]
//            )
//            .aspectRatio(contentMode: .fit)
            .serialize(as: .PNG)
            .loadDiskFileSynchronously()
            .cacheMemoryOnly()
            .fade(duration: 0.25)
            .onSuccess { result in
                print("Image loaded from cache: \(result.cacheType)")
            }
            .onFailure { error in
                print("Error: \(error)")
            }
            .aspectRatio(contentMode: .fit)
            .frame(width: 36, height: 36)
    }
}
