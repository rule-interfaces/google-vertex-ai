public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1QueryReasoningEngineResponse: Hashable, Sendable, JSON.Coded {
        public var output: JSON?

        public init(output: JSON? = nil) {
            self.output = output
        }
    }
}
