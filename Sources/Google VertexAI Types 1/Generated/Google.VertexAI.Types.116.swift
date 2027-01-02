import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRunEvaluationConfigPromptTemplate: Hashable, Sendable, JSON.Coded {
        @Named("gcsUri")
        public var gcsUri: String?
        @Named("promptTemplate")
        public var promptTemplate: String?

        public init(gcsUri: String? = nil, promptTemplate: String? = nil) {
            self.gcsUri = gcsUri
            self.promptTemplate = promptTemplate
        }
    }
}
