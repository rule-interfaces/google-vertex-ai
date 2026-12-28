import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityTraceScopePredicate: Hashable, Sendable, JSON.Coded {
        public var duration: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate?
        @Named("serviceVersion")
        public var serviceVersion: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityStringPredicate?
        @Named("totalTokenUsage")
        public var totalTokenUsage: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate?

        public init(
            duration: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate? = nil,
            serviceVersion: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityStringPredicate? = nil,
            totalTokenUsage: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate? = nil
        ) {
            self.duration = duration
            self.serviceVersion = serviceVersion
            self.totalTokenUsage = totalTokenUsage
        }
    }
}
