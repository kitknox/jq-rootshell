// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "jq-rootshell",
    platforms: [
        .iOS(.v15),
        .macCatalyst(.v15),
        .visionOS(.v1),
    ],
    products: [
        .library(name: "jq_ios", targets: ["jq_ios"]),
    ],
    targets: [
        .binaryTarget(
            name: "jq_ios",
            url: "https://github.com/kitknox/jq-rootshell/releases/download/v0.1.1/jq_ios.xcframework.zip",
            checksum: "838a044850606e72938d7fcc6e9a06af72e420c496ea96ed3fa606547d1ac82d"
        ),
    ]
)
