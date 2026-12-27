import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRequest: Hashable, Sendable, JSON.Coded {
        @Named("candidateResponses")
        public var candidateResponses: [Google.VertexAI.GoogleCloudAiplatformV1CandidateResponse]?
        @Named("goldenResponse")
        public var goldenResponse: Google.VertexAI.GoogleCloudAiplatformV1CandidateResponse?
        public var prompt: Google.VertexAI.GoogleCloudAiplatformV1EvaluationPrompt?
        public var rubrics: [String: Google.VertexAI.GoogleCloudAiplatformV1RubricGroup]?

        public init(
            candidateResponses: [Google.VertexAI.GoogleCloudAiplatformV1CandidateResponse]? = nil,
            goldenResponse: Google.VertexAI.GoogleCloudAiplatformV1CandidateResponse? = nil,
            prompt: Google.VertexAI.GoogleCloudAiplatformV1EvaluationPrompt? = nil,
            rubrics: [String: Google.VertexAI.GoogleCloudAiplatformV1RubricGroup]? = nil
        ) {
            self.candidateResponses = candidateResponses
            self.goldenResponse = goldenResponse
            self.prompt = prompt
            self.rubrics = rubrics
        }
    }
}
