import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerationConfigRoutingConfigAutoRoutingMode: Hashable, Sendable, JSON.Coded {
        @Named("modelRoutingPreference")
        public var modelRoutingPreference: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigRoutingConfigAutoRoutingMode.ModelRoutingPreference?

        public init(modelRoutingPreference: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigRoutingConfigAutoRoutingMode.ModelRoutingPreference? = nil) {
            self.modelRoutingPreference = modelRoutingPreference
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigRoutingConfigAutoRoutingMode.ModelRoutingPreference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN": .unknown
            case "PRIORITIZE_QUALITY": .prioritizeQuality
            case "BALANCED": .balanced
            case "PRIORITIZE_COST": .prioritizeCost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "UNKNOWN"
        case .prioritizeQuality: "PRIORITIZE_QUALITY"
        case .balanced: "BALANCED"
        case .prioritizeCost: "PRIORITIZE_COST"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigRoutingConfigAutoRoutingMode {
    public enum ModelRoutingPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case prioritizeQuality
        case balanced
        case prioritizeCost
        case other(String)
    }
}
