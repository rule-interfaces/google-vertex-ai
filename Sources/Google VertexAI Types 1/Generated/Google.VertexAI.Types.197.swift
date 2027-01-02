public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FluencySpec: Hashable, Sendable, JSON.Coded {
        public var version: Int32?

        public init(version: Int32? = nil) {
            self.version = version
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FulfillmentInstance: Hashable, Sendable, JSON.Coded {
        public var instruction: String?
        public var prediction: String?

        public init(instruction: String? = nil, prediction: String? = nil) {
            self.instruction = instruction
            self.prediction = prediction
        }
    }
}
