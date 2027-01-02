public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RubricCritiqueResult: Hashable, Sendable, JSON.Coded {
        public var rubric: String?
        public var verdict: Bool?

        public init(rubric: String? = nil, verdict: Bool? = nil) {
            self.rubric = rubric
            self.verdict = verdict
        }
    }
}
