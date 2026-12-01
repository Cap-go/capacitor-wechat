// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorWechat",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorWechat",
            targets: ["CapacitorWechatPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/yanyin1986/WechatOpenSDK.git", from: "2.0.7")
    ],
    targets: [
        .target(
            name: "CapacitorWechatPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "WechatOpenSDK", package: "WechatOpenSDK")
            ],
            path: "ios/Sources/CapacitorWechatPlugin"),
        .testTarget(
            name: "CapacitorWechatPluginTests",
            dependencies: ["CapacitorWechatPlugin"],
            path: "ios/Tests/CapacitorWechatPluginTests")
    ]
)
