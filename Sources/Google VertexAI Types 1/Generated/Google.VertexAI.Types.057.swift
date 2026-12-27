import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelSourceInfo: Hashable, Sendable, JSON.Coded {
        public var copy: Bool?
        @Named("sourceType")
        public var sourceType: Google.VertexAI.GoogleCloudAiplatformV1ModelSourceInfo.SourceType?

        public init(copy: Bool? = nil, sourceType: Google.VertexAI.GoogleCloudAiplatformV1ModelSourceInfo.SourceType? = nil) {
            self.copy = copy
            self.sourceType = sourceType
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ModelSourceInfo.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODEL_SOURCE_TYPE_UNSPECIFIED": .modelSourceTypeUnspecified
            case "AUTOML": .automl
            case "CUSTOM": .custom
            case "BQML": .bqml
            case "MODEL_GARDEN": .modelGarden
            case "GENIE": .genie
            case "CUSTOM_TEXT_EMBEDDING": .customTextEmbedding
            case "MARKETPLACE": .marketplace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modelSourceTypeUnspecified: "MODEL_SOURCE_TYPE_UNSPECIFIED"
        case .automl: "AUTOML"
        case .custom: "CUSTOM"
        case .bqml: "BQML"
        case .modelGarden: "MODEL_GARDEN"
        case .genie: "GENIE"
        case .customTextEmbedding: "CUSTOM_TEXT_EMBEDDING"
        case .marketplace: "MARKETPLACE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ModelSourceInfo {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modelSourceTypeUnspecified
        case automl
        case custom
        case bqml
        case modelGarden
        case genie
        case customTextEmbedding
        case marketplace
        case other(String)
    }
}
