import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilitySessionScopePredicate: Hashable, Sendable, JSON.Coded {
        public var duration: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate?
        @Named("modelCallErrors")
        public var modelCallErrors: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate?
        @Named("modelCalls")
        public var modelCalls: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate?
        @Named("serviceVersion")
        public var serviceVersion: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityStringPredicate?
        @Named("toolCallErrors")
        public var toolCallErrors: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate?
        @Named("toolCalls")
        public var toolCalls: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate?
        @Named("totalTokenUsage")
        public var totalTokenUsage: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate?
        @Named("userTurns")
        public var userTurns: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate?

        public init(
            duration: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate? = nil,
            modelCallErrors: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate? = nil,
            modelCalls: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate? = nil,
            serviceVersion: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityStringPredicate? = nil,
            toolCallErrors: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate? = nil,
            toolCalls: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate? = nil,
            totalTokenUsage: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate? = nil,
            userTurns: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate? = nil
        ) {
            self.duration = duration
            self.modelCallErrors = modelCallErrors
            self.modelCalls = modelCalls
            self.serviceVersion = serviceVersion
            self.toolCallErrors = toolCallErrors
            self.toolCalls = toolCalls
            self.totalTokenUsage = totalTokenUsage
            self.userTurns = userTurns
        }
    }
}
