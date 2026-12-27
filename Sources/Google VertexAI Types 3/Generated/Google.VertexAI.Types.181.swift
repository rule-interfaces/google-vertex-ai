import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerateLossClustersRequestEvaluationResultList: Hashable, Sendable, JSON.Coded {
        @Named("evaluationResults")
        public var evaluationResults: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationResult]?

        public init(evaluationResults: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationResult]? = nil) {
            self.evaluationResults = evaluationResults
        }
    }
}
