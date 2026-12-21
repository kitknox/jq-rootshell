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
            url: "https://github.com/kitknox/jq-rootshell/releases/download/v0.1.2/jq_ios.xcframework.zip",
            checksum: "80cec6aea9836f3132753e38e92d687fd40cf78ba2a9abe5a50f095bd060cb43"
        ),
    ]
)
