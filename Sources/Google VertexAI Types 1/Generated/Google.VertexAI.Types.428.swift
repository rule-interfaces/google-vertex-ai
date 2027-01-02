import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1GoogleSearchResultStepGoogleSearchResultItem: Hashable, Sendable, JSON.Coded {
        @Named("searchSuggestions")
        public var searchSuggestions: String?

        public init(searchSuggestions: String? = nil) {
            self.searchSuggestions = searchSuggestions
        }
    }
}
