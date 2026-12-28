import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1GoogleSearchResultDelta: Hashable, Sendable, JSON.Coded {
        @Named("isError")
        public var isError: Bool?
        public var result: [Google.VertexAI.GenaiVertexV1GoogleSearchResultContentGoogleSearchResult]?

        public init(isError: Bool? = nil, result: [Google.VertexAI.GenaiVertexV1GoogleSearchResultContentGoogleSearchResult]? = nil) {
            self.isError = isError
            self.result = result
        }
    }
}
