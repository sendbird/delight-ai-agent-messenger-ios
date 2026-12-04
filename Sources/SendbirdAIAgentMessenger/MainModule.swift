//
//  MainModule.swift
//  SendbirdAIAgentMessenger
//
//  Created by Tez Park on 3/22/25.
//

import Foundation

@_spi(SendbirdInternal) import SendbirdAIAgentCore
@_exported import SendbirdAIAgentCore

public extension AIAgentMessenger {
    /// Initializes the AIAgentMessenger.
    /// - Parameters:
    ///  - appId: The Sendbird application ID.
    ///  - paramsBuilder: An optional builder for initialization parameters.
    /// - Throws: When the app ID is empty or a host is invalid.
    ///
    /// Calling it again with the same app ID and API host keeps the current session and its data,
    /// and leaves the log level as it is. A different app ID or API host starts a new client and
    /// clears the SDK caches the previous one used.
    ///
    ///  - Note: The initialization of the AIAgentMessenger and its Plugin implementation is handled here.
    static func initialize(
        appId: String,
        paramsBuilder: AIAgentMessenger.InitializeParamsBuilder? = nil
    ) throws {
        // INFO: The initialization of the AIAgentMessenger and its Plugin implementation is handled here.
        try AIAgentMessenger.baseInitialize(
            appId: appId,
            paramsBuilder: paramsBuilder
        )
    }
}
