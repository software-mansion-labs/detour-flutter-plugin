// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "detour_flutter_plugin",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "detour-flutter-plugin", targets: ["detour_flutter_plugin"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/software-mansion-labs/ios-detour", from: "1.3.0")
    ],
    targets: [
        .target(
            name: "detour_flutter_plugin",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "Detour", package: "ios-detour")
            ],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
