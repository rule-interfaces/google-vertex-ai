import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualityInstance: Hashable, Sendable, JSON.Coded {
        @Named("baselinePrediction")
        public var baselinePrediction: String?
        public var context: String?
        public var instruction: String?
        public var prediction: String?
        public var reference: String?

        public init(baselinePrediction: String? = nil, context: String? = nil, instruction: String? = nil, prediction: String? = nil, reference: String? = nil) {
            self.baselinePrediction = baselinePrediction
            self.context = context
            self.instruction = instruction
            self.prediction = prediction
            self.reference = reference
        }
    }
}
