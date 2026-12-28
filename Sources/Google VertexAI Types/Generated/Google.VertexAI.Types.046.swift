import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationResult: Hashable, Sendable, JSON.Coded {
        @Named("candidateResults")
        public var candidateResults: [Google.VertexAI.GoogleCloudAiplatformV1CandidateResult]?
        @Named("evaluationRequest")
        public var evaluationRequest: String?
        @Named("evaluationRun")
        public var evaluationRun: String?
        public var metadata: JSON?
        public var metric: String?
        public var request: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRequest?

        public init(
            candidateResults: [Google.VertexAI.GoogleCloudAiplatformV1CandidateResult]? = nil,
            evaluationRequest: String? = nil,
            evaluationRun: String? = nil,
            metadata: JSON? = nil,
            metric: String? = nil,
            request: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRequest? = nil
        ) {
            self.candidateResults = candidateResults
            self.evaluationRequest = evaluationRequest
            self.evaluationRun = evaluationRun
            self.metadata = metadata
            self.metric = metric
            self.request = request
        }
    }
}
