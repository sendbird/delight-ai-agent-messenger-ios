// swift-tools-version:5.10
import PackageDescription

let package = Package(
    name: "SendbirdAIAgentMessenger",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "SendbirdAIAgentMessenger", targets: ["SendbirdAIAgentMessenger"])
    ],
    dependencies: [
        .package(url: "https://github.com/sendbird/sendbird-ios-distribution", exact: "1.0.5")
    ],
    targets: [
        .binaryTarget(
            name: "SendbirdAIAgentCore",
            url: "https://github.com/sendbird/delight-ai-agent-messenger-ios/releases/download/2.0.0-beta.1/SendbirdAIAgentCore.xcframework.zip",
            checksum: "f98b83202bcde4e07d98da3637f0d9af4446f2ae3923308e95809dc95edd4298"
        ),
        .target(
            name: "SendbirdAIAgentMessenger",
            dependencies: [
                .target(name: "SendbirdAIAgentCore"),
                .product(name: "SendbirdMarkdownUI", package: "sendbird-ios-distribution"),
                .product(name: "SendbirdNetworkImage", package: "sendbird-ios-distribution"),
                .product(name: "MessageTemplateRenderer", package: "sendbird-ios-distribution"),
            ]
        )
    ]
)
