public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExactMatchInstance: Hashable, Sendable, JSON.Coded {
        public var prediction: String?
        public var reference: String?

        public init(prediction: String? = nil, reference: String? = nil) {
            self.prediction = prediction
            self.reference = reference
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FluencyInstance: Hashable, Sendable, JSON.Coded {
        public var prediction: String?

        public init(prediction: String? = nil) {
            self.prediction = prediction
        }
    }
}
