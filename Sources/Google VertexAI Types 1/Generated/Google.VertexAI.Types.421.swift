import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1DocumentContentSpreadsheetProcessingOptions: Hashable, Sendable, JSON.Coded {
        @Named("contentLayers")
        public var contentLayers: [Google.VertexAI.GenaiVertexV1DocumentContentSpreadsheetProcessingOptions.ContentLayers]?
        @Named("sheetIndex")
        public var sheetIndex: Int32?
        @Named("visibleCells")
        public var visibleCells: String?

        public init(contentLayers: [Google.VertexAI.GenaiVertexV1DocumentContentSpreadsheetProcessingOptions.ContentLayers]? = nil, sheetIndex: Int32? = nil, visibleCells: String? = nil) {
            self.contentLayers = contentLayers
            self.sheetIndex = sheetIndex
            self.visibleCells = visibleCells
        }
    }
}

extension Google.VertexAI.GenaiVertexV1DocumentContentSpreadsheetProcessingOptions.ContentLayers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTENT_LAYER_UNSPECIFIED": .contentLayerUnspecified
            case "VISUAL": .visual
            case "DATA": .data
            case "FORMULAS": .formulas
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contentLayerUnspecified: "CONTENT_LAYER_UNSPECIFIED"
        case .visual: "VISUAL"
        case .data: "DATA"
        case .formulas: "FORMULAS"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1DocumentContentSpreadsheetProcessingOptions {
    public enum ContentLayers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contentLayerUnspecified
        case visual
        case data
        case formulas
        case other(String)
    }
}
