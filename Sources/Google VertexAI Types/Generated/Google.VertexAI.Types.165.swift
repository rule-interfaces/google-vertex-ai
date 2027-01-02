import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1VertexRagStore: Hashable, Sendable, JSON.Coded {
        @Named("ragResources")
        public var ragResources: [Google.VertexAI.GoogleCloudAiplatformV1VertexRagStoreRagResource]?
        @Named("ragRetrievalConfig")
        public var ragRetrievalConfig: Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfig?
        @Named("similarityTopK")
        public var similarityTopK: Int32?
        @Named("vectorDistanceThreshold")
        public var vectorDistanceThreshold: Google.ProtocolBuffers.Floating?

        public init(
            ragResources: [Google.VertexAI.GoogleCloudAiplatformV1VertexRagStoreRagResource]? = nil,
            ragRetrievalConfig: Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfig? = nil,
            similarityTopK: Int32? = nil,
            vectorDistanceThreshold: Google.ProtocolBuffers.Floating? = nil
        ) {
            self.ragResources = ragResources
            self.ragRetrievalConfig = ragRetrievalConfig
            self.similarityTopK = similarityTopK
            self.vectorDistanceThreshold = vectorDistanceThreshold
        }
    }
}
