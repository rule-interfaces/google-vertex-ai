import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RetrievalMetadata: Hashable, Sendable, JSON.Coded {
        @Named("googleSearchDynamicRetrievalScore")
        public var googleSearchDynamicRetrievalScore: Double?

        public init(googleSearchDynamicRetrievalScore: Double? = nil) {
            self.googleSearchDynamicRetrievalScore = googleSearchDynamicRetrievalScore
        }
    }
}
