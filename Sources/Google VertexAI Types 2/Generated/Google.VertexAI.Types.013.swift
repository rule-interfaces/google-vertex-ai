import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AgentAnomalyDetectionScope: Hashable, Sendable, JSON.Coded {
        @Named("autoEnroll")
        public var autoEnroll: Bool?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("logBuckets")
        public var logBuckets: [String]?
        public var name: String?
        @Named("observabilityBuckets")
        public var observabilityBuckets: [String]?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1AgentAnomalyDetectionScope.State?

        public init(
            autoEnroll: Bool? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            logBuckets: [String]? = nil,
            name: String? = nil,
            observabilityBuckets: [String]? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1AgentAnomalyDetectionScope.State? = nil
        ) {
            self.autoEnroll = autoEnroll
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.logBuckets = logBuckets
            self.name = name
            self.observabilityBuckets = observabilityBuckets
            self.state = state
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AgentAnomalyDetectionScope.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "CREATING": .creating
            case "ACTIVE": .active
            case "DELETING": .deleting
            case "FAILED": .failed
            case "UPDATING": .updating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .creating: "CREATING"
        case .active: "ACTIVE"
        case .deleting: "DELETING"
        case .failed: "FAILED"
        case .updating: "UPDATING"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AgentAnomalyDetectionScope {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case creating
        case active
        case deleting
        case failed
        case updating
        case other(String)
    }
}
