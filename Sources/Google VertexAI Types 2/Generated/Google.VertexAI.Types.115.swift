public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExecuteSandboxEnvironmentResponse: Hashable, Sendable, JSON.Coded {
        public var outputs: [Google.VertexAI.GoogleCloudAiplatformV1Chunk]?

        public init(outputs: [Google.VertexAI.GoogleCloudAiplatformV1Chunk]? = nil) {
            self.outputs = outputs
        }
    }
}
