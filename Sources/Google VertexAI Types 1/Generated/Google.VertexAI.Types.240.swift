import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagFileParsingConfigLayoutParser: Hashable, Sendable, JSON.Coded {
        @Named("maxParsingRequestsPerMin")
        public var maxParsingRequestsPerMin: Int32?
        @Named("processorName")
        public var processorName: String?

        public init(maxParsingRequestsPerMin: Int32? = nil, processorName: String? = nil) {
            self.maxParsingRequestsPerMin = maxParsingRequestsPerMin
            self.processorName = processorName
        }
    }
}
