import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GoogleSearchRetrieval: Hashable, Sendable, JSON.Coded {
        @Named("dynamicRetrievalConfig")
        public var dynamicRetrievalConfig: Google.VertexAI.GoogleCloudAiplatformV1DynamicRetrievalConfig?

        public init(dynamicRetrievalConfig: Google.VertexAI.GoogleCloudAiplatformV1DynamicRetrievalConfig? = nil) {
            self.dynamicRetrievalConfig = dynamicRetrievalConfig
        }
    }
}
