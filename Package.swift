// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "AJSITunesAPI",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "AJSITunesAPI", targets: ["AJSITunesAPI"]),
        .library(name: "Mantle", targets: ["Mantle"])
    ],
    dependencies: [
        .package(url: "https://github.com/johannesd/AFNetworking.git", .upToNextMinor(from: "2.7.1"))
    ],
    targets: [
        .target(
            name: "AJSITunesAPI",
            dependencies: [
                .product(name: "AFNetworking", package: "AFNetworking"),
                "Mantle"
            ],
            path: "AJSITunesAPI",
            publicHeadersPath: "include",
            cSettings: [.headerSearchPath("include/AJSITunesAPI")]
        ),
        .target(
            name: "Mantle",
            path: "Mantle",
            exclude: ["LICENSE.md"],
            publicHeadersPath: "include",
            cSettings: [.headerSearchPath("include/Mantle")]
        )
    ]
)
