import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PSCAutomationConfig: Hashable, Sendable, JSON.Coded {
        @Named("errorMessage")
        public var errorMessage: String?
        @Named("forwardingRule")
        public var forwardingRule: String?
        @Named("ipAddress")
        public var ipAddress: String?
        public var network: String?
        @Named("projectId")
        public var projectId: String?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1PSCAutomationConfig.State?

        public init(
            errorMessage: String? = nil,
            forwardingRule: String? = nil,
            ipAddress: String? = nil,
            network: String? = nil,
            projectId: String? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1PSCAutomationConfig.State? = nil
        ) {
            self.errorMessage = errorMessage
            self.forwardingRule = forwardingRule
            self.ipAddress = ipAddress
            self.network = network
            self.projectId = projectId
            self.state = state
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PSCAutomationConfig.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PSC_AUTOMATION_STATE_UNSPECIFIED": .pscAutomationStateUnspecified
            case "PSC_AUTOMATION_STATE_SUCCESSFUL": .pscAutomationStateSuccessful
            case "PSC_AUTOMATION_STATE_FAILED": .pscAutomationStateFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pscAutomationStateUnspecified: "PSC_AUTOMATION_STATE_UNSPECIFIED"
        case .pscAutomationStateSuccessful: "PSC_AUTOMATION_STATE_SUCCESSFUL"
        case .pscAutomationStateFailed: "PSC_AUTOMATION_STATE_FAILED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PSCAutomationConfig {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pscAutomationStateUnspecified
        case pscAutomationStateSuccessful
        case pscAutomationStateFailed
        case other(String)
    }
}
