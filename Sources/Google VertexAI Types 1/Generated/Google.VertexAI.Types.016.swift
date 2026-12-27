public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CompletionStats: Hashable, Sendable, JSON.Coded {
        @Named("failedCount")
        public var failedCount: Coder::Coder.Text<Int64>?
        @Named("incompleteCount")
        public var incompleteCount: Coder::Coder.Text<Int64>?
        @Named("successfulCount")
        public var successfulCount: Coder::Coder.Text<Int64>?
        @Named("successfulForecastPointCount")
        public var successfulForecastPointCount: Coder::Coder.Text<Int64>?

        public init(
            failedCount: Coder::Coder.Text<Int64>? = nil,
            incompleteCount: Coder::Coder.Text<Int64>? = nil,
            successfulCount: Coder::Coder.Text<Int64>? = nil,
            successfulForecastPointCount: Coder::Coder.Text<Int64>? = nil
        ) {
            self.failedCount = failedCount
            self.incompleteCount = incompleteCount
            self.successfulCount = successfulCount
            self.successfulForecastPointCount = successfulForecastPointCount
        }
    }
}
