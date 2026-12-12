// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let libmpvVersion = "v0.0.6"
let libmpvURL = "https://github.com/alexmercerind/libmpv-build/releases/download/\(libmpvVersion)/libmpv_ios_universal_audio.zip"
let libmpvChecksum = "58321377f695452f72ba4dceccd3e27a1227ac1d19863cc9d2ef3334dd6d5623"

let package = Package(
    name: "media_kit_libs_ios_audio",
    platforms: [
        .iOS("14.0")
    ],
    products: [
        .library(name: "media-kit-libs-ios-audio", targets: ["media_kit_libs_ios_audio", "Mpv"]),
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
            name: "media_kit_libs_ios_audio",
            dependencies: [.target(name: "Mpv")],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
