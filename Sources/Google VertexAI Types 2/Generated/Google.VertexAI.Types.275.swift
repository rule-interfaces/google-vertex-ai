import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PointwiseMetricResult: Hashable, Sendable, JSON.Coded {
        @Named("customOutput")
        public var customOutput: Google.VertexAI.GoogleCloudAiplatformV1CustomOutput?
        public var explanation: String?
        public var score: Double?

        public init(customOutput: Google.VertexAI.GoogleCloudAiplatformV1CustomOutput? = nil, explanation: String? = nil, score: Double? = nil) {
            self.customOutput = customOutput
            self.explanation = explanation
            self.score = score
        }
    }
}
