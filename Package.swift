// swift-tools-version:5.10
import PackageDescription

let package = Package(
    name: "SendbirdAIAgentMessenger",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "SendbirdAIAgentMessenger", targets: ["SendbirdAIAgentMessenger"])
    ],
    dependencies: [
        .package(url: "https://github.com/sendbird/sendbird-ios-distribution", revision: "234a8811f51aef9810ae33ffe0c5471969a30e66")
    ],
    targets: [
        .binaryTarget(
            name: "SendbirdAIAgentCore",
            url: "https://github.com/sendbird/delight-ai-agent-messenger-ios/releases/download/0.0.0-citest.1/SendbirdAIAgentCore.xcframework.zip",
            checksum: "3645e1af98868e305957456fcbdbfa0b8e9877f97336cba66ec0235661e6dcb6"
        ),
        .target(
            name: "SendbirdAIAgentMessenger",
            dependencies: [
                .target(name: "SendbirdAIAgentCore"),
                .product(name: "SendbirdMarkdownUI", package: "sendbird-ios-distribution"),
                .product(name: "SendbirdNetworkImage", package: "sendbird-ios-distribution"),
                .product(name: "SendbirdMessageTemplateRenderer", package: "sendbird-ios-distribution"),
            ]
        )
    ]
)
