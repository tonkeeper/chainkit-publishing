// swift-tools-version: 6.2
//
// ChainKit 26.12.0 (Release)
// Built from f68ac824d2187364d33e9a32625b1ad673f2da08
// with kotlin 2.4.10 | Xcode 26.6 | iOS SDK 26.5 | wallet-core 4.10.0

import PackageDescription

let package = Package(
    name: "ChainKit",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "ChainKit",
            targets: ["ChainKit", "ChainKitSupport"]
        ),
        .library(
            name: "WalletCore",
            targets: ["WalletCore", "WalletCoreSwiftProtobuf"]
        )
    ],
    dependencies: [],
    targets: [
        .binaryTarget(
            name: "ChainKit",
            url: "https://github.com/tonkeeper/chainkit-publishing/releases/download/26.12.0/ChainKit.xcframework.zip",
            checksum: "ba39e53e14bc17be807f300694409c79cd70a21ad00bf1d01709d945dec4ce5c"
        ),
        .binaryTarget(
            name: "WalletCore",
            url: "https://github.com/trustwallet/wallet-core/releases/download/4.10.0/WalletCore.xcframework.zip",
            checksum: "edd5dc6d32ae674252c5f4f016939d325d0618afa30c278f71b47b3d93c97293"
        ),
        .binaryTarget(
            name: "WalletCoreSwiftProtobuf",
            url: "https://github.com/trustwallet/wallet-core/releases/download/4.10.0/WalletCoreSwiftProtobuf.xcframework.zip",
            checksum: "246a72cd03d4c470cc17b3e71be686e495fc40224baa3361ccfe6bae9c890f9f"
        ),
        .target(
            name: "ChainKitSupport",
            dependencies: [
                "WalletCore",
                "WalletCoreSwiftProtobuf"
            ],
            path: "Sources/ChainKitSupport"
        )
    ]
)
