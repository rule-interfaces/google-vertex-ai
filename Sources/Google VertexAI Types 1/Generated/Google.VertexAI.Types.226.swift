public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CometResult: Hashable, Sendable, JSON.Coded {
        public var score: Double?

        public init(score: Double? = nil) {
            self.score = score
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FluencyResult: Hashable, Sendable, JSON.Coded {
        public var confidence: Double?
        public var explanation: String?
        public var score: Double?

        public init(confidence: Double? = nil, explanation: String? = nil, score: Double? = nil) {
            self.confidence = confidence
            self.explanation = explanation
            self.score = score
        }
    }
}
