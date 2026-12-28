import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RetrieveContextsRequestVertexRagStore: Hashable, Sendable, JSON.Coded {
        @Named("ragResources")
        public var ragResources: [Google.VertexAI.GoogleCloudAiplatformV1RetrieveContextsRequestVertexRagStoreRagResource]?
        @Named("vectorDistanceThreshold")
        public var vectorDistanceThreshold: Double?

        public init(ragResources: [Google.VertexAI.GoogleCloudAiplatformV1RetrieveContextsRequestVertexRagStoreRagResource]? = nil, vectorDistanceThreshold: Double? = nil) {
            self.ragResources = ragResources
            self.vectorDistanceThreshold = vectorDistanceThreshold
        }
    }
}
