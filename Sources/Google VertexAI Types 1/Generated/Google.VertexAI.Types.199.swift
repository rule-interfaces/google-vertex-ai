public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GroundednessSpec: Hashable, Sendable, JSON.Coded {
        public var version: Int32?

        public init(version: Int32? = nil) {
            self.version = version
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MetricxInstance: Hashable, Sendable, JSON.Coded {
        public var prediction: String?
        public var reference: String?
        public var source: String?

        public init(prediction: String? = nil, reference: String? = nil, source: String? = nil) {
            self.prediction = prediction
            self.reference = reference
            self.source = source
        }
    }
}
