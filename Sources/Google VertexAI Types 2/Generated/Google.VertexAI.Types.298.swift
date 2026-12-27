public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CitationMetadata: Hashable, Sendable, JSON.Coded {
        public var citations: [Google.VertexAI.GoogleCloudAiplatformV1Citation]?

        public init(citations: [Google.VertexAI.GoogleCloudAiplatformV1Citation]? = nil) {
            self.citations = citations
        }
    }
}
