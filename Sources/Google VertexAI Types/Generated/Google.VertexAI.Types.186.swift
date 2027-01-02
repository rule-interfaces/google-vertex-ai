public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RetrieveContextsResponse: Hashable, Sendable, JSON.Coded {
        public var contexts: Google.VertexAI.GoogleCloudAiplatformV1RagContexts?

        public init(contexts: Google.VertexAI.GoogleCloudAiplatformV1RagContexts? = nil) {
            self.contexts = contexts
        }
    }
}
