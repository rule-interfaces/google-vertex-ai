import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EmbedContentRequestEmbedContentConfig: Hashable, Sendable, JSON.Coded {
        @Named("audioTrackExtraction")
        public var audioTrackExtraction: Bool?
        @Named("autoTruncate")
        public var autoTruncate: Bool?
        @Named("documentOcr")
        public var documentOcr: Bool?
        @Named("outputDimensionality")
        public var outputDimensionality: Int32?
        @Named("taskType")
        public var taskType: Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequestEmbedContentConfig.TaskType?
        public var title: String?

        public init(
            audioTrackExtraction: Bool? = nil,
            autoTruncate: Bool? = nil,
            documentOcr: Bool? = nil,
            outputDimensionality: Int32? = nil,
            taskType: Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequestEmbedContentConfig.TaskType? = nil,
            title: String? = nil
        ) {
            self.audioTrackExtraction = audioTrackExtraction
            self.autoTruncate = autoTruncate
            self.documentOcr = documentOcr
            self.outputDimensionality = outputDimensionality
            self.taskType = taskType
            self.title = title
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequestEmbedContentConfig.TaskType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNSPECIFIED": .unspecified
            case "RETRIEVAL_QUERY": .retrievalQuery
            case "RETRIEVAL_DOCUMENT": .retrievalDocument
            case "SEMANTIC_SIMILARITY": .semanticSimilarity
            case "CLASSIFICATION": .classification
            case "CLUSTERING": .clustering
            case "QUESTION_ANSWERING": .questionAnswering
            case "FACT_VERIFICATION": .factVerification
            case "CODE_RETRIEVAL_QUERY": .codeRetrievalQuery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "UNSPECIFIED"
        case .retrievalQuery: "RETRIEVAL_QUERY"
        case .retrievalDocument: "RETRIEVAL_DOCUMENT"
        case .semanticSimilarity: "SEMANTIC_SIMILARITY"
        case .classification: "CLASSIFICATION"
        case .clustering: "CLUSTERING"
        case .questionAnswering: "QUESTION_ANSWERING"
        case .factVerification: "FACT_VERIFICATION"
        case .codeRetrievalQuery: "CODE_RETRIEVAL_QUERY"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequestEmbedContentConfig {
    public enum TaskType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case retrievalQuery
        case retrievalDocument
        case semanticSimilarity
        case classification
        case clustering
        case questionAnswering
        case factVerification
        case codeRetrievalQuery
        case other(String)
    }
}
