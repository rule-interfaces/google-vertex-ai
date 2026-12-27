import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DatasetCustomMetric: Hashable, Sendable, JSON.Coded {
        @Named("aggregationFunction")
        public var aggregationFunction: String?
        @Named("displayName")
        public var displayName: String?

        public init(aggregationFunction: String? = nil, displayName: String? = nil) {
            self.aggregationFunction = aggregationFunction
            self.displayName = displayName
        }
    }
}
