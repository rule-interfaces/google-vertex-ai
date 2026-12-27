import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CustomCodeExecutionSpec: Hashable, Sendable, JSON.Coded {
        @Named("evaluationFunction")
        public var evaluationFunction: String?

        public init(evaluationFunction: String? = nil) {
            self.evaluationFunction = evaluationFunction
        }
    }
}
