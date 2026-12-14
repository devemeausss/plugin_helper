// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "plugin_helper",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        // Hyphenated so the product can be used as a CFBundleIdentifier.
        .library(name: "plugin-helper", targets: ["plugin_helper"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "plugin_helper",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ],
            cSettings: [
                .headerSearchPath("include/plugin_helper")
            ]
        )
    ]
)
