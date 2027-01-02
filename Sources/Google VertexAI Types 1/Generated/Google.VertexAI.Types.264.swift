import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DynamicRetrievalConfig: Hashable, Sendable, JSON.Coded {
        @Named("dynamicThreshold")
        public var dynamicThreshold: Google.ProtocolBuffers.Floating?
        public var mode: Google.VertexAI.GoogleCloudAiplatformV1DynamicRetrievalConfig.Mode?

        public init(dynamicThreshold: Google.ProtocolBuffers.Floating? = nil, mode: Google.VertexAI.GoogleCloudAiplatformV1DynamicRetrievalConfig.Mode? = nil) {
            self.dynamicThreshold = dynamicThreshold
            self.mode = mode
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1DynamicRetrievalConfig.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODE_UNSPECIFIED": .modeUnspecified
            case "MODE_DYNAMIC": .modeDynamic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modeUnspecified: "MODE_UNSPECIFIED"
        case .modeDynamic: "MODE_DYNAMIC"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1DynamicRetrievalConfig {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modeUnspecified
        case modeDynamic
        case other(String)
    }
}
