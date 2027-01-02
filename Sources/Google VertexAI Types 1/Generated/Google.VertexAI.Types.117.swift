import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SummaryMetrics: Hashable, Sendable, JSON.Coded {
        @Named("failedItems")
        public var failedItems: Int32?
        public var metrics: JSON?
        @Named("totalItems")
        public var totalItems: Int32?

        public init(failedItems: Int32? = nil, metrics: JSON? = nil, totalItems: Int32? = nil) {
            self.failedItems = failedItems
            self.metrics = metrics
            self.totalItems = totalItems
        }
    }
}
