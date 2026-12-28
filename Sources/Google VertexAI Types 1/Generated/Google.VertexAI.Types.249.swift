import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DocumentMediaMetadata: Hashable, Sendable, JSON.Coded {
        @Named("contentLayers")
        public var contentLayers: [Google.VertexAI.GoogleCloudAiplatformV1DocumentMediaMetadata.ContentLayers]?
        @Named("endPage")
        public var endPage: Int32?
        @Named("startPage")
        public var startPage: Int32?

        public init(contentLayers: [Google.VertexAI.GoogleCloudAiplatformV1DocumentMediaMetadata.ContentLayers]? = nil, endPage: Int32? = nil, startPage: Int32? = nil) {
            self.contentLayers = contentLayers
            self.endPage = endPage
            self.startPage = startPage
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1DocumentMediaMetadata.ContentLayers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTENT_LAYER_UNSPECIFIED": .contentLayerUnspecified
            case "PAGE_IMAGE": .pageImage
            case "PAGE_TEXT": .pageText
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contentLayerUnspecified: "CONTENT_LAYER_UNSPECIFIED"
        case .pageImage: "PAGE_IMAGE"
        case .pageText: "PAGE_TEXT"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1DocumentMediaMetadata {
    public enum ContentLayers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contentLayerUnspecified
        case pageImage
        case pageText
        case other(String)
    }
}
