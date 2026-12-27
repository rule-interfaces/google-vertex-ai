import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1Retrieval: Hashable, Sendable, JSON.Coded {
        @Named("exaAiSearchConfig")
        public var exaAiSearchConfig: Google.VertexAI.GenaiVertexV1ExaAISearchConfig?
        @Named("parallelAiSearchConfig")
        public var parallelAiSearchConfig: Google.VertexAI.GenaiVertexV1ParallelAISearchConfig?
        @Named("ragStoreConfig")
        public var ragStoreConfig: Google.VertexAI.GenaiVertexV1RagStoreConfig?
        @Named("retrievalTypes")
        public var retrievalTypes: [Google.VertexAI.GenaiVertexV1Retrieval.RetrievalTypes]?
        @Named("vertexAiSearchConfig")
        public var vertexAiSearchConfig: Google.VertexAI.GenaiVertexV1VertexAISearchConfig?

        public init(
            exaAiSearchConfig: Google.VertexAI.GenaiVertexV1ExaAISearchConfig? = nil,
            parallelAiSearchConfig: Google.VertexAI.GenaiVertexV1ParallelAISearchConfig? = nil,
            ragStoreConfig: Google.VertexAI.GenaiVertexV1RagStoreConfig? = nil,
            retrievalTypes: [Google.VertexAI.GenaiVertexV1Retrieval.RetrievalTypes]? = nil,
            vertexAiSearchConfig: Google.VertexAI.GenaiVertexV1VertexAISearchConfig? = nil
        ) {
            self.exaAiSearchConfig = exaAiSearchConfig
            self.parallelAiSearchConfig = parallelAiSearchConfig
            self.ragStoreConfig = ragStoreConfig
            self.retrievalTypes = retrievalTypes
            self.vertexAiSearchConfig = vertexAiSearchConfig
        }
    }
}

extension Google.VertexAI.GenaiVertexV1Retrieval.RetrievalTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RETRIEVAL_TYPE_UNSPECIFIED": .retrievalTypeUnspecified
            case "RETRIEVAL_TYPE_VERTEX_AI_SEARCH": .retrievalTypeVertexAiSearch
            case "RETRIEVAL_TYPE_RAG_STORE": .retrievalTypeRagStore
            case "RETRIEVAL_TYPE_EXA_AI_SEARCH": .retrievalTypeExaAiSearch
            case "RETRIEVAL_TYPE_PARALLEL_AI_SEARCH": .retrievalTypeParallelAiSearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .retrievalTypeUnspecified: "RETRIEVAL_TYPE_UNSPECIFIED"
        case .retrievalTypeVertexAiSearch: "RETRIEVAL_TYPE_VERTEX_AI_SEARCH"
        case .retrievalTypeRagStore: "RETRIEVAL_TYPE_RAG_STORE"
        case .retrievalTypeExaAiSearch: "RETRIEVAL_TYPE_EXA_AI_SEARCH"
        case .retrievalTypeParallelAiSearch: "RETRIEVAL_TYPE_PARALLEL_AI_SEARCH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1Retrieval {
    public enum RetrievalTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retrievalTypeUnspecified
        case retrievalTypeVertexAiSearch
        case retrievalTypeRagStore
        case retrievalTypeExaAiSearch
        case retrievalTypeParallelAiSearch
        case other(String)
    }
}
