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
            url: "https://github.com/monarch-sdk/MonarchSDK/releases/download/0.1.3/MonarchSDK.xcframework.zip",
            checksum: "f6dce98c118b577f8d069d6ac2b2344b273028dcb2d73298526203d2f587bd30"
        ),
    ]
)
