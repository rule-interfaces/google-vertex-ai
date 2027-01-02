import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Retrieval: Hashable, Sendable, JSON.Coded {
        @Named("disableAttribution")
        public var disableAttribution: Bool?
        @Named("externalApi")
        public var externalApi: Google.VertexAI.GoogleCloudAiplatformV1ExternalApi?
        @Named("vertexAiSearch")
        public var vertexAiSearch: Google.VertexAI.GoogleCloudAiplatformV1VertexAISearch?
        @Named("vertexRagStore")
        public var vertexRagStore: Google.VertexAI.GoogleCloudAiplatformV1VertexRagStore?

        public init(
            disableAttribution: Bool? = nil,
            externalApi: Google.VertexAI.GoogleCloudAiplatformV1ExternalApi? = nil,
            vertexAiSearch: Google.VertexAI.GoogleCloudAiplatformV1VertexAISearch? = nil,
            vertexRagStore: Google.VertexAI.GoogleCloudAiplatformV1VertexRagStore? = nil
        ) {
            self.disableAttribution = disableAttribution
            self.externalApi = externalApi
            self.vertexAiSearch = vertexAiSearch
            self.vertexRagStore = vertexRagStore
        }
    }
}
