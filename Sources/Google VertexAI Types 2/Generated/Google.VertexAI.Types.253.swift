public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityTraceScope: Hashable, Sendable, JSON.Coded {
        public var filter: [Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityTraceScopePredicate]?

        public init(filter: [Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityTraceScopePredicate]? = nil) {
            self.filter = filter
        }
    }
}
