import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1RetrievalCallDelta: Hashable, Sendable, JSON.Coded {
        public var arguments: Google.VertexAI.GenaiVertexV1RetrievalCallStepRetrievalStepArguments?
        @Named("retrievalType")
        public var retrievalType: Google.VertexAI.GenaiVertexV1RetrievalCallDelta.RetrievalType?

        public init(arguments: Google.VertexAI.GenaiVertexV1RetrievalCallStepRetrievalStepArguments? = nil, retrievalType: Google.VertexAI.GenaiVertexV1RetrievalCallDelta.RetrievalType? = nil) {
            self.arguments = arguments
            self.retrievalType = retrievalType
        }
    }
}

extension Google.VertexAI.GenaiVertexV1RetrievalCallDelta.RetrievalType {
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

extension Google.VertexAI.GenaiVertexV1RetrievalCallDelta {
    public enum RetrievalType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retrievalTypeUnspecified
        case retrievalTypeVertexAiSearch
        case retrievalTypeRagStore
        case retrievalTypeExaAiSearch
        case retrievalTypeParallelAiSearch
        case other(String)
    }
}
