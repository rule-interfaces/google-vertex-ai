public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CompactionConfigLlmSummarizationConfig: Hashable, Sendable, JSON.Coded {
        public var mode: Google.VertexAI.GoogleCloudAiplatformV1CompactionConfigLlmSummarizationConfig.Mode?

        public init(mode: Google.VertexAI.GoogleCloudAiplatformV1CompactionConfigLlmSummarizationConfig.Mode? = nil) {
            self.mode = mode
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CompactionConfigLlmSummarizationConfig.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODE_UNSPECIFIED": .modeUnspecified
            case "AUTO": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modeUnspecified: "MODE_UNSPECIFIED"
        case .auto: "AUTO"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CompactionConfigLlmSummarizationConfig {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modeUnspecified
        case auto
        case other(String)
    }
}
