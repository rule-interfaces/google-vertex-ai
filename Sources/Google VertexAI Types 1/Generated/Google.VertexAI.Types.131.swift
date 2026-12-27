import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NearestNeighborQueryStringFilter: Hashable, Sendable, JSON.Coded {
        @Named("allowTokens")
        public var allowTokens: [String]?
        @Named("denyTokens")
        public var denyTokens: [String]?
        public var name: String?

        public init(allowTokens: [String]? = nil, denyTokens: [String]? = nil, name: String? = nil) {
            self.allowTokens = allowTokens
            self.denyTokens = denyTokens
            self.name = name
        }
    }
}
