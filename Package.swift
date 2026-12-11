// swift-tools-version:5.10
import PackageDescription

let package = Package(
    name: "DelightAIAgentMessenger",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "DelightAIAgentMessenger", targets: ["DelightAIAgentMessenger"])
    ],
    dependencies: [
        .package(url: "https://github.com/sendbird/sendbird-ios-distribution", exact: "1.0.5")
    ],
    targets: [
        .binaryTarget(
            name: "DelightAIAgentCore",
            url: "https://github.com/sendbird/delight-ai-agent-messenger-ios/releases/download/2.0.0-beta.2/DelightAIAgentCore.xcframework.zip",
            checksum: "815b56c408fec37be61cd1c64e2011ad9e8fbd999597516391aff689e3761479"
        ),
        .target(
            name: "DelightAIAgentMessenger",
            dependencies: [
                .target(name: "DelightAIAgentCore"),
                .product(name: "SendbirdMarkdownUI", package: "sendbird-ios-distribution"),
                .product(name: "SendbirdNetworkImage", package: "sendbird-ios-distribution"),
                .product(name: "MessageTemplateRenderer", package: "sendbird-ios-distribution"),
            ]
        )
    ]
)
