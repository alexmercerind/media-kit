// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let libmpvVersion = "v0.0.6"
let libmpvURL = "https://github.com/alexmercerind/libmpv-build/releases/download/\(libmpvVersion)/libmpv_macos_universal_audio.zip"
let libmpvChecksum = "3323691aeedf9035bdbdeeade70d805035540641f6dd9008e609b90dbd37c03f"

let package = Package(
    name: "media_kit_libs_macos_audio",
    platforms: [
        .macOS("10.15")
    ],
    products: [
        .library(name: "media-kit-libs-macos-audio", targets: ["media_kit_libs_macos_audio", "Mpv"]),
        .library(name: "Mpv", targets: ["Mpv"])
    ],
    dependencies: [],
    targets: [
        .binaryTarget(
            name: "Mpv",
            url: libmpvURL,
            checksum: libmpvChecksum
        ),
        .target(
            name: "media_kit_libs_macos_audio",
            dependencies: [.target(name: "Mpv")],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
