import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RubricVerdict: Hashable, Sendable, JSON.Coded {
        @Named("evaluatedRubric")
        public var evaluatedRubric: Google.VertexAI.GoogleCloudAiplatformV1Rubric?
        public var reasoning: String?
        public var verdict: Bool?

        public init(evaluatedRubric: Google.VertexAI.GoogleCloudAiplatformV1Rubric? = nil, reasoning: String? = nil, verdict: Bool? = nil) {
            self.evaluatedRubric = evaluatedRubric
            self.reasoning = reasoning
            self.verdict = verdict
        }
    }
}
