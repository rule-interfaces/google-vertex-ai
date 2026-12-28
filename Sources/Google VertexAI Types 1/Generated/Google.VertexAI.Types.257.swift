import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PartToolCall: Hashable, Sendable, JSON.Coded {
        public var args: [String: JSON]?
        public var id: String?
        @Named("toolType")
        public var toolType: Google.VertexAI.GoogleCloudAiplatformV1PartToolCall.ToolType?

        public init(args: [String: JSON]? = nil, id: String? = nil, toolType: Google.VertexAI.GoogleCloudAiplatformV1PartToolCall.ToolType? = nil) {
            self.args = args
            self.id = id
            self.toolType = toolType
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PartToolCall.ToolType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TOOL_TYPE_UNSPECIFIED": .toolTypeUnspecified
            case "GOOGLE_SEARCH_WEB": .googleSearchWeb
            case "GOOGLE_SEARCH_IMAGE": .googleSearchImage
            case "URL_CONTEXT": .urlContext
            case "GOOGLE_MAPS": .googleMaps
            case "MEDIA_PROCESSING": .mediaProcessing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toolTypeUnspecified: "TOOL_TYPE_UNSPECIFIED"
        case .googleSearchWeb: "GOOGLE_SEARCH_WEB"
        case .googleSearchImage: "GOOGLE_SEARCH_IMAGE"
        case .urlContext: "URL_CONTEXT"
        case .googleMaps: "GOOGLE_MAPS"
        case .mediaProcessing: "MEDIA_PROCESSING"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PartToolCall {
    public enum ToolType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toolTypeUnspecified
        case googleSearchWeb
        case googleSearchImage
        case urlContext
        case googleMaps
        case mediaProcessing
        case other(String)
    }
}
