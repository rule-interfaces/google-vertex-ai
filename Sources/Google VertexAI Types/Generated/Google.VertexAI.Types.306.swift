import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1RagStoreConfig: Hashable, Sendable, JSON.Coded {
        @Named("ragResources")
        public var ragResources: [Google.VertexAI.GenaiVertexV1RagStoreConfigRagResource]?
        @Named("ragRetrievalConfig")
        public var ragRetrievalConfig: Google.VertexAI.GenaiVertexV1RagStoreConfigRagRetrievalConfig?

        public init(ragResources: [Google.VertexAI.GenaiVertexV1RagStoreConfigRagResource]? = nil, ragRetrievalConfig: Google.VertexAI.GenaiVertexV1RagStoreConfigRagRetrievalConfig? = nil) {
            self.ragResources = ragResources
            self.ragRetrievalConfig = ragRetrievalConfig
        }
    }
}
