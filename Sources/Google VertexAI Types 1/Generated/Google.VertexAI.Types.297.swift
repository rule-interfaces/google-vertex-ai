public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BoolArray: Hashable, Sendable, JSON.Coded {
        public var values: [Bool]?

        public init(values: [Bool]? = nil) {
            self.values = values
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DoubleArray: Hashable, Sendable, JSON.Coded {
        public var values: [Double]?

        public init(values: [Double]? = nil) {
            self.values = values
        }
    }
}
