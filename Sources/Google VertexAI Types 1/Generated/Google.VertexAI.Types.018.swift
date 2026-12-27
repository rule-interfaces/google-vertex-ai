import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ManualBatchTuningParameters: Hashable, Sendable, JSON.Coded {
        @Named("batchSize")
        public var batchSize: Int32?

        public init(batchSize: Int32? = nil) {
            self.batchSize = batchSize
        }
    }
}
