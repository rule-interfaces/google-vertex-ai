import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GatewayConfig: Hashable, Sendable, JSON.Coded {
        @Named("allowedProjects")
        public var allowedProjects: [String]?
        @Named("dnsRecord")
        public var dnsRecord: String?
        @Named("dnsZoneName")
        public var dnsZoneName: String?
        @Named("ipAddress")
        public var ipAddress: String?
        public var network: String?
        @Named("pscEndpoint")
        public var pscEndpoint: String?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1GatewayConfig.State?
        public var subnetwork: String?

        public init(
            allowedProjects: [String]? = nil,
            dnsRecord: String? = nil,
            dnsZoneName: String? = nil,
            ipAddress: String? = nil,
            network: String? = nil,
            pscEndpoint: String? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1GatewayConfig.State? = nil,
            subnetwork: String? = nil
        ) {
            self.allowedProjects = allowedProjects
            self.dnsRecord = dnsRecord
            self.dnsZoneName = dnsZoneName
            self.ipAddress = ipAddress
            self.network = network
            self.pscEndpoint = pscEndpoint
            self.state = state
            self.subnetwork = subnetwork
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1GatewayConfig.State {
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

extension Google.VertexAI.GoogleCloudAiplatformV1GatewayConfig {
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
