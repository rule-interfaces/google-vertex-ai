import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1GoogleSearchCallStep: Hashable, Sendable, JSON.Coded {
        public var arguments: Google.VertexAI.GenaiVertexV1GoogleSearchCallStepGoogleSearchCallStepArguments?
        @Named("searchType")
        public var searchType: Google.VertexAI.GenaiVertexV1GoogleSearchCallStep.SearchType?

        public init(arguments: Google.VertexAI.GenaiVertexV1GoogleSearchCallStepGoogleSearchCallStepArguments? = nil, searchType: Google.VertexAI.GenaiVertexV1GoogleSearchCallStep.SearchType? = nil) {
            self.arguments = arguments
            self.searchType = searchType
        }
    }
}

extension Google.VertexAI.GenaiVertexV1GoogleSearchCallStep.SearchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SEARCH_TYPE_UNSPECIFIED": .searchTypeUnspecified
            case "SEARCH_TYPE_WEB_SEARCH": .searchTypeWebSearch
            case "SEARCH_TYPE_IMAGE_SEARCH": .searchTypeImageSearch
            case "SEARCH_TYPE_ENTERPRISE_WEB_SEARCH": .searchTypeEnterpriseWebSearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .searchTypeUnspecified: "SEARCH_TYPE_UNSPECIFIED"
        case .searchTypeWebSearch: "SEARCH_TYPE_WEB_SEARCH"
        case .searchTypeImageSearch: "SEARCH_TYPE_IMAGE_SEARCH"
        case .searchTypeEnterpriseWebSearch: "SEARCH_TYPE_ENTERPRISE_WEB_SEARCH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1GoogleSearchCallStep {
    public enum SearchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case searchTypeUnspecified
        case searchTypeWebSearch
        case searchTypeImageSearch
        case searchTypeEnterpriseWebSearch
        case other(String)
    }
}
