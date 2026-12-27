import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilitySessionScope: Hashable, Sendable, JSON.Coded {
        public var filter: [Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilitySessionScopePredicate]?
        @Named("inactivityTrigger")
        public var inactivityTrigger: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilitySessionScopeInactivityTrigger?

        public init(
            filter: [Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilitySessionScopePredicate]? = nil,
            inactivityTrigger: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilitySessionScopeInactivityTrigger? = nil
        ) {
            self.filter = filter
            self.inactivityTrigger = inactivityTrigger
        }
    }
}
