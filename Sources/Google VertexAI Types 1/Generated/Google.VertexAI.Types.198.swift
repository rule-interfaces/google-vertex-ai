public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FulfillmentSpec: Hashable, Sendable, JSON.Coded {
        public var version: Int32?

        public init(version: Int32? = nil) {
            self.version = version
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GroundednessInstance: Hashable, Sendable, JSON.Coded {
        public var context: String?
        public var prediction: String?

        public init(context: String? = nil, prediction: String? = nil) {
            self.context = context
            self.prediction = prediction
        }
    }
}
