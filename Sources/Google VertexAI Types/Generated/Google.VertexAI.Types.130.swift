public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SandboxEnvironment: Hashable, Sendable, JSON.Coded {
        @Named("connectionInfo")
        public var connectionInfo: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentConnectionInfo?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("latestSandboxEnvironmentSnapshot")
        public var latestSandboxEnvironmentSnapshot: String?
        public var name: String?
        public var owner: String?
        @Named("sandboxEnvironmentSnapshot")
        public var sandboxEnvironmentSnapshot: String?
        @Named("sandboxEnvironmentTemplate")
        public var sandboxEnvironmentTemplate: String?
        public var spec: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpec?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironment.State?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            connectionInfo: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentConnectionInfo? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            latestSandboxEnvironmentSnapshot: String? = nil,
            name: String? = nil,
            owner: String? = nil,
            sandboxEnvironmentSnapshot: String? = nil,
            sandboxEnvironmentTemplate: String? = nil,
            spec: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpec? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironment.State? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.connectionInfo = connectionInfo
            self.createTime = createTime
            self.displayName = displayName
            self.expireTime = expireTime
            self.latestSandboxEnvironmentSnapshot = latestSandboxEnvironmentSnapshot
            self.name = name
            self.owner = owner
            self.sandboxEnvironmentSnapshot = sandboxEnvironmentSnapshot
            self.sandboxEnvironmentTemplate = sandboxEnvironmentTemplate
            self.spec = spec
            self.state = state
            self.ttl = ttl
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironment.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "STATE_PROVISIONING": .stateProvisioning
            case "STATE_RUNNING": .stateRunning
            case "STATE_DEPROVISIONING": .stateDeprovisioning
            case "STATE_TERMINATED": .stateTerminated
            case "STATE_DELETED": .stateDeleted
            case "STATE_PAUSED": .statePaused
            case "STATE_PAUSING": .statePausing
            case "STATE_RESUMING": .stateResuming
            case "STATE_STOPPING": .stateStopping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .stateProvisioning: "STATE_PROVISIONING"
        case .stateRunning: "STATE_RUNNING"
        case .stateDeprovisioning: "STATE_DEPROVISIONING"
        case .stateTerminated: "STATE_TERMINATED"
        case .stateDeleted: "STATE_DELETED"
        case .statePaused: "STATE_PAUSED"
        case .statePausing: "STATE_PAUSING"
        case .stateResuming: "STATE_RESUMING"
        case .stateStopping: "STATE_STOPPING"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironment {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case stateProvisioning
        case stateRunning
        case stateDeprovisioning
        case stateTerminated
        case stateDeleted
        case statePaused
        case statePausing
        case stateResuming
        case stateStopping
        case other(String)
    }
}
