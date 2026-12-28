public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1InteractionUsageGroundingToolCount: Hashable, Sendable, JSON.Coded {
        public var count: Int32?
        public var type: Google.VertexAI.GenaiVertexV1InteractionUsageGroundingToolCount.TypeValue?

        public init(count: Int32? = nil, type: Google.VertexAI.GenaiVertexV1InteractionUsageGroundingToolCount.TypeValue? = nil) {
            self.count = count
            self.type = type
        }
    }
}

extension Google.VertexAI.GenaiVertexV1InteractionUsageGroundingToolCount.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "GOOGLE_SEARCH": .googleSearch
            case "GOOGLE_MAPS": .googleMaps
            case "RETRIEVAL": .retrieval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .googleSearch: "GOOGLE_SEARCH"
        case .googleMaps: "GOOGLE_MAPS"
        case .retrieval: "RETRIEVAL"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1InteractionUsageGroundingToolCount {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case googleSearch
        case googleMaps
        case retrieval
        case other(String)
    }
}
