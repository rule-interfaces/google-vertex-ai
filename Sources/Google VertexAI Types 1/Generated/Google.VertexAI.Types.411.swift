public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FunctionResponseMediaResolution: Hashable, Sendable, JSON.Coded {
        public var level: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseMediaResolution.Level?

        public init(level: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseMediaResolution.Level? = nil) {
            self.level = level
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseMediaResolution.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MEDIA_RESOLUTION_UNSPECIFIED": .mediaResolutionUnspecified
            case "MEDIA_RESOLUTION_LOW": .mediaResolutionLow
            case "MEDIA_RESOLUTION_MEDIUM": .mediaResolutionMedium
            case "MEDIA_RESOLUTION_HIGH": .mediaResolutionHigh
            case "MEDIA_RESOLUTION_ULTRA_HIGH": .mediaResolutionUltraHigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mediaResolutionUnspecified: "MEDIA_RESOLUTION_UNSPECIFIED"
        case .mediaResolutionLow: "MEDIA_RESOLUTION_LOW"
        case .mediaResolutionMedium: "MEDIA_RESOLUTION_MEDIUM"
        case .mediaResolutionHigh: "MEDIA_RESOLUTION_HIGH"
        case .mediaResolutionUltraHigh: "MEDIA_RESOLUTION_ULTRA_HIGH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseMediaResolution {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mediaResolutionUnspecified
        case mediaResolutionLow
        case mediaResolutionMedium
        case mediaResolutionHigh
        case mediaResolutionUltraHigh
        case other(String)
    }
}
