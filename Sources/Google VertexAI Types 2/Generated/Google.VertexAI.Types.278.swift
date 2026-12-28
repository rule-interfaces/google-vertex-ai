import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RubricBasedInstructionFollowingResult: Hashable, Sendable, JSON.Coded {
        @Named("rubricCritiqueResults")
        public var rubricCritiqueResults: [Google.VertexAI.GoogleCloudAiplatformV1RubricCritiqueResult]?
        public var score: Double?

        public init(rubricCritiqueResults: [Google.VertexAI.GoogleCloudAiplatformV1RubricCritiqueResult]? = nil, score: Double? = nil) {
            self.rubricCritiqueResults = rubricCritiqueResults
            self.score = score
        }
    }
}
