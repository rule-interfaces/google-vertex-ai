import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelEvaluationModelEvaluationExplanationSpec: Hashable, Sendable, JSON.Coded {
        @Named("explanationSpec")
        public var explanationSpec: Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpec?
        @Named("explanationType")
        public var explanationType: String?

        public init(explanationSpec: Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpec? = nil, explanationType: String? = nil) {
            self.explanationSpec = explanationSpec
            self.explanationType = explanationType
        }
    }
}
