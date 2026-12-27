// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MonarchSDK",
    platforms: [.iOS("18.0")],
    products: [
        .library(name: "MonarchSDK", targets: ["MonarchSDK"]),
    ],
    targets: [
        .binaryTarget(
            name: "MonarchSDK",
            url: "https://github.com/monarch-sdk/MonarchSDK/releases/download/0.2.1/MonarchSDK.xcframework.zip",
            checksum: "371c83b3d02c68aed8078de05ad7da65f4c465bc31eb383339c542cdb619ce98"
        ),
    ]
)
