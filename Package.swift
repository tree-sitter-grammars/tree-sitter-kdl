// swift-tools-version:5.6

import Foundation
import PackageDescription

let dir = Context.packageDirectory
let dir = Context.packageDirectory
var sources = ["src/parser.c"]
if FileManager.default.fileExists(atPath: "\(dir)/src/scanner.c") {
    sources.append("src/scanner.c")
}

let package = Package(
    name: "TreeSitterKDL",
    products: [
        .library(name: "TreeSitterKDL", targets: ["TreeSitterKDL"]),
    ],
    targets: [
        .target(
            name: "TreeSitterKDL",
            dependencies: [],
            path: ".",
            sources: sources,
            resources: [
                .copy("queries")
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")]
        )
    ],
    cLanguageStandard: .c11
)
