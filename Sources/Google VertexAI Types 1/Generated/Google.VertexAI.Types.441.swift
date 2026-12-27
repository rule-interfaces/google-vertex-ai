public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CustomCodeExecutionResult: Hashable, Sendable, JSON.Coded {
        public var score: Double?

        public init(score: Double? = nil) {
            self.score = score
        }
    }
}
