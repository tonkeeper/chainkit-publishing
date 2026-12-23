// swift-tools-version: 6.2
//
// ChainKit 26.12.10 (Release)
// Built from 5d2913c4df1bd91ef7299d63cfe75c26acd09314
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
            url: "https://github.com/tonkeeper/chainkit-publishing/releases/download/26.12.10/ChainKit.xcframework.zip",
            checksum: "03b98de14adec778804cf5c5fec189ccd4782f9fc3bb32d867be3af472aae553"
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
