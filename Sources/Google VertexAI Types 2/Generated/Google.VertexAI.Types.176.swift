import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RetrieveContextsRequestVertexRagStore: Hashable, Sendable, JSON.Coded {
        @Named("ragResources")
        public var ragResources: [Google.VertexAI.GoogleCloudAiplatformV1RetrieveContextsRequestVertexRagStoreRagResource]?
        @Named("vectorDistanceThreshold")
        public var vectorDistanceThreshold: Google.ProtocolBuffers.Floating?

        public init(ragResources: [Google.VertexAI.GoogleCloudAiplatformV1RetrieveContextsRequestVertexRagStoreRagResource]? = nil, vectorDistanceThreshold: Google.ProtocolBuffers.Floating? = nil) {
            self.ragResources = ragResources
            self.vectorDistanceThreshold = vectorDistanceThreshold
        }
    }
}
