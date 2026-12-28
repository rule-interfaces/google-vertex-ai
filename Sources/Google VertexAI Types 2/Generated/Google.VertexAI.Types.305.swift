import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1UrlContextMetadata: Hashable, Sendable, JSON.Coded {
        @Named("urlMetadata")
        public var urlMetadata: [Google.VertexAI.GoogleCloudAiplatformV1UrlMetadata]?

        public init(urlMetadata: [Google.VertexAI.GoogleCloudAiplatformV1UrlMetadata]? = nil) {
            self.urlMetadata = urlMetadata
        }
    }
}
