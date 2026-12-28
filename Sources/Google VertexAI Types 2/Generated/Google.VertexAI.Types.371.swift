import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1UrlMetadata: Hashable, Sendable, JSON.Coded {
        @Named("retrievedUrl")
        public var retrievedUrl: String?
        @Named("urlRetrievalStatus")
        public var urlRetrievalStatus: Google.VertexAI.GoogleCloudAiplatformV1UrlMetadata.UrlRetrievalStatus?

        public init(retrievedUrl: String? = nil, urlRetrievalStatus: Google.VertexAI.GoogleCloudAiplatformV1UrlMetadata.UrlRetrievalStatus? = nil) {
            self.retrievedUrl = retrievedUrl
            self.urlRetrievalStatus = urlRetrievalStatus
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1UrlMetadata.UrlRetrievalStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "URL_RETRIEVAL_STATUS_UNSPECIFIED": .urlRetrievalStatusUnspecified
            case "URL_RETRIEVAL_STATUS_SUCCESS": .urlRetrievalStatusSuccess
            case "URL_RETRIEVAL_STATUS_ERROR": .urlRetrievalStatusError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .urlRetrievalStatusUnspecified: "URL_RETRIEVAL_STATUS_UNSPECIFIED"
        case .urlRetrievalStatusSuccess: "URL_RETRIEVAL_STATUS_SUCCESS"
        case .urlRetrievalStatusError: "URL_RETRIEVAL_STATUS_ERROR"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1UrlMetadata {
    public enum UrlRetrievalStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case urlRetrievalStatusUnspecified
        case urlRetrievalStatusSuccess
        case urlRetrievalStatusError
        case other(String)
    }
}
