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
            url: "https://github.com/monarch-sdk/MonarchSDK/releases/download/0.2.0/MonarchSDK.xcframework.zip",
            checksum: "2acb85d63cf4e4552f853f1b3bab0393887fc41355c5a79306f378810f66e83b"
        ),
    ]
)
