public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExplanationSpec: Hashable, Sendable, JSON.Coded {
        public var metadata: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadata?
        public var parameters: Google.VertexAI.GoogleCloudAiplatformV1ExplanationParameters?

        public init(metadata: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadata? = nil, parameters: Google.VertexAI.GoogleCloudAiplatformV1ExplanationParameters? = nil) {
            self.metadata = metadata
            self.parameters = parameters
        }
    }
}
