import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CloudLoggingConfigTracingContext: Hashable, Sendable, JSON.Coded {
        @Named("conversationId")
        public var conversationId: String?
        @Named("spanId")
        public var spanId: String?
        @Named("traceId")
        public var traceId: String?

        public init(conversationId: String? = nil, spanId: String? = nil, traceId: String? = nil) {
            self.conversationId = conversationId
            self.spanId = spanId
            self.traceId = traceId
        }
    }
}
