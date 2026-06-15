// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "get_thumbnail_video",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "get-thumbnail-video", targets: ["get_thumbnail_video"])
    ],
    dependencies: [
        .package(url: "https://github.com/SDWebImage/libwebp-Xcode.git", from: "1.5.0")
    ],
    targets: [
        .target(
            name: "get_thumbnail_video",
            dependencies: [
                .product(name: "libwebp", package: "libwebp-Xcode")
            ],
            resources: [
                .process("Resources")
            ],
            cSettings: [
                .headerSearchPath("include/get_thumbnail_video")
            ]
        )
    ]
)
