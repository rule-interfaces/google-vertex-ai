import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluatedAnnotationExplanation: Hashable, Sendable, JSON.Coded {
        public var explanation: Google.VertexAI.GoogleCloudAiplatformV1Explanation?
        @Named("explanationType")
        public var explanationType: String?

        public init(explanation: Google.VertexAI.GoogleCloudAiplatformV1Explanation? = nil, explanationType: String? = nil) {
            self.explanation = explanation
            self.explanationType = explanationType
        }
    }
}
