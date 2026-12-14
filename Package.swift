// swift-tools-version: 5.9
import PackageDescription

// The iOS app compiles these same sources. Keep the rules and persistence testable
// without SwiftUI or an iOS SDK.
let package = Package(
    name: "LengeTracker",
    platforms: [.macOS(.v14), .iOS(.v17)],
    products: [.library(name: "TrackerCore", targets: ["TrackerCore"])],
    targets: [
        .target(name: "TrackerCore", path: "ios/Lenge/Core"),
        .testTarget(name: "TrackerCoreTests", dependencies: ["TrackerCore"])
    ]
)
