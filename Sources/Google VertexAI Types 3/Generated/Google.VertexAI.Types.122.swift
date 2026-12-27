public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PersistentResource: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var error: Google.VertexAI.GoogleRpcStatus?
        public var labels: [String: String]?
        public var name: String?
        public var network: String?
        @Named("pscInterfaceConfig")
        public var pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig?
        @Named("reservedIpRanges")
        public var reservedIpRanges: [String]?
        @Named("resourcePools")
        public var resourcePools: [Google.VertexAI.GoogleCloudAiplatformV1ResourcePool]?
        @Named("resourceRuntime")
        public var resourceRuntime: Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntime?
        @Named("resourceRuntimeSpec")
        public var resourceRuntimeSpec: Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntimeSpec?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1PersistentResource.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            network: String? = nil,
            pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig? = nil,
            reservedIpRanges: [String]? = nil,
            resourcePools: [Google.VertexAI.GoogleCloudAiplatformV1ResourcePool]? = nil,
            resourceRuntime: Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntime? = nil,
            resourceRuntimeSpec: Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntimeSpec? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1PersistentResource.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.error = error
            self.labels = labels
            self.name = name
            self.network = network
            self.pscInterfaceConfig = pscInterfaceConfig
            self.reservedIpRanges = reservedIpRanges
            self.resourcePools = resourcePools
            self.resourceRuntime = resourceRuntime
            self.resourceRuntimeSpec = resourceRuntimeSpec
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.startTime = startTime
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PersistentResource.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "PROVISIONING": .provisioning
            case "RUNNING": .running
            case "STOPPING": .stopping
            case "ERROR": .error
            case "REBOOTING": .rebooting
            case "UPDATING": .updating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .provisioning: "PROVISIONING"
        case .running: "RUNNING"
        case .stopping: "STOPPING"
        case .error: "ERROR"
        case .rebooting: "REBOOTING"
        case .updating: "UPDATING"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PersistentResource {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case provisioning
        case running
        case stopping
        case error
        case rebooting
        case updating
        case other(String)
    }
}
