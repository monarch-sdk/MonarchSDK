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
            url: "https://github.com/monarch-sdk/MonarchSDK/releases/download/0.2.2/MonarchSDK.xcframework.zip",
            checksum: "8f4195996d4975b030eae78e8d549a511ebf0ee556c79a53f8c00eb20aa57de6"
        ),
    ]
)
