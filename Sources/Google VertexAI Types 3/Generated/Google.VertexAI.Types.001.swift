import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EmbedContentRequest: Hashable, Sendable, JSON.Coded {
        @Named("autoTruncate")
        public var autoTruncate: Bool?
        public var content: Google.VertexAI.GoogleCloudAiplatformV1Content?
        @Named("embedContentConfig")
        public var embedContentConfig: Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequestEmbedContentConfig?
        public var labels: [String: String]?
        public var model: String?
        @Named("outputDimensionality")
        public var outputDimensionality: Int32?
        @Named("taskType")
        public var taskType: Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequest.TaskType?
        public var title: String?

        public init(
            autoTruncate: Bool? = nil,
            content: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
            embedContentConfig: Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequestEmbedContentConfig? = nil,
            labels: [String: String]? = nil,
            model: String? = nil,
            outputDimensionality: Int32? = nil,
            taskType: Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequest.TaskType? = nil,
            title: String? = nil
        ) {
            self.autoTruncate = autoTruncate
            self.content = content
            self.embedContentConfig = embedContentConfig
            self.labels = labels
            self.model = model
            self.outputDimensionality = outputDimensionality
            self.taskType = taskType
            self.title = title
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequest.TaskType {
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

extension Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequest {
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
