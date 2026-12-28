public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SemanticGovernancePolicyEngine: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("gatewayConfigs")
        public var gatewayConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1GatewayConfig]?
        @Named("ipAddress")
        public var ipAddress: String?
        public var name: String?
        @Named("pscForwardingRule")
        public var pscForwardingRule: String?
        @Named("pscServiceAttachment")
        public var pscServiceAttachment: String?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyEngine.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            gatewayConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1GatewayConfig]? = nil,
            ipAddress: String? = nil,
            name: String? = nil,
            pscForwardingRule: String? = nil,
            pscServiceAttachment: String? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyEngine.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.gatewayConfigs = gatewayConfigs
            self.ipAddress = ipAddress
            self.name = name
            self.pscForwardingRule = pscForwardingRule
            self.pscServiceAttachment = pscServiceAttachment
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyEngine.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "PROVISIONING": .provisioning
            case "ACTIVE": .active
            case "DEPROVISIONING": .deprovisioning
            case "INACTIVE": .inactive
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .provisioning: "PROVISIONING"
        case .active: "ACTIVE"
        case .deprovisioning: "DEPROVISIONING"
        case .inactive: "INACTIVE"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyEngine {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case provisioning
        case active
        case deprovisioning
        case inactive
        case failed
        case other(String)
    }
}
