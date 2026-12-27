public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AskContextsResponse: Hashable, Sendable, JSON.Coded {
        public var contexts: Google.VertexAI.GoogleCloudAiplatformV1RagContexts?
        public var response: String?

        public init(contexts: Google.VertexAI.GoogleCloudAiplatformV1RagContexts? = nil, response: String? = nil) {
            self.contexts = contexts
            self.response = response
        }
    }
}
