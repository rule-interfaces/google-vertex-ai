public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1QuestionAnsweringHelpfulnessInstance: Hashable, Sendable, JSON.Coded {
        public var context: String?
        public var instruction: String?
        public var prediction: String?
        public var reference: String?

        public init(context: String? = nil, instruction: String? = nil, prediction: String? = nil, reference: String? = nil) {
            self.context = context
            self.instruction = instruction
            self.prediction = prediction
            self.reference = reference
        }
    }
}
