import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SpreadsheetMetadata: Hashable, Sendable, JSON.Coded {
        @Named("contentLayers")
        public var contentLayers: [Google.VertexAI.GoogleCloudAiplatformV1SpreadsheetMetadata.ContentLayers]?
        @Named("sheetIndex")
        public var sheetIndex: Int32?
        @Named("visibleCells")
        public var visibleCells: String?

        public init(contentLayers: [Google.VertexAI.GoogleCloudAiplatformV1SpreadsheetMetadata.ContentLayers]? = nil, sheetIndex: Int32? = nil, visibleCells: String? = nil) {
            self.contentLayers = contentLayers
            self.sheetIndex = sheetIndex
            self.visibleCells = visibleCells
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SpreadsheetMetadata.ContentLayers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTENT_LAYER_UNSPECIFIED": .contentLayerUnspecified
            case "DATA": .data
            case "FORMULAS": .formulas
            case "VISUAL": .visual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contentLayerUnspecified: "CONTENT_LAYER_UNSPECIFIED"
        case .data: "DATA"
        case .formulas: "FORMULAS"
        case .visual: "VISUAL"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SpreadsheetMetadata {
    public enum ContentLayers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contentLayerUnspecified
        case data
        case formulas
        case visual
        case other(String)
    }
}
