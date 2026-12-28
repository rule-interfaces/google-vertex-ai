import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExternalApiElasticSearchParams: Hashable, Sendable, JSON.Coded {
        public var index: String?
        @Named("numHits")
        public var numHits: Int32?
        @Named("searchTemplate")
        public var searchTemplate: String?

        public init(index: String? = nil, numHits: Int32? = nil, searchTemplate: String? = nil) {
            self.index = index
            self.numHits = numHits
            self.searchTemplate = searchTemplate
        }
    }
}
