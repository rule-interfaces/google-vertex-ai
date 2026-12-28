public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagContexts: Hashable, Sendable, JSON.Coded {
        public var contexts: [Google.VertexAI.GoogleCloudAiplatformV1RagContextsContext]?

        public init(contexts: [Google.VertexAI.GoogleCloudAiplatformV1RagContextsContext]? = nil) {
            self.contexts = contexts
        }
    }
}
