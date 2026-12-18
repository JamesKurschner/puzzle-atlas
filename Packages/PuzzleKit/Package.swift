// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "PuzzleKit",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [.library(name: "PuzzleKit", targets: ["PuzzleKit"])],
    targets: [
        .target(name: "PuzzleKit"),
        .testTarget(name: "PuzzleKitTests", dependencies: ["PuzzleKit"]),
    ]
)
