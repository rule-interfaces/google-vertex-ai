public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SandboxEnvironmentTemplateNetworkPort: Hashable, Sendable, JSON.Coded {
        public var port: Int32?
        public var `protocol`: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateNetworkPort.ProtocolValue?

        public init(port: Int32? = nil, protocol: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateNetworkPort.ProtocolValue? = nil) {
            self.port = port
            self.`protocol` = `protocol`
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateNetworkPort.ProtocolValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROTOCOL_UNSPECIFIED": .protocolUnspecified
            case "TCP": .tcp
            case "UDP": .udp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .protocolUnspecified: "PROTOCOL_UNSPECIFIED"
        case .tcp: "TCP"
        case .udp: "UDP"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateNetworkPort {
    public enum ProtocolValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case protocolUnspecified
        case tcp
        case udp
        case other(String)
    }
}
