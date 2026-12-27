public import Coder
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilitySessionScopeInactivityTrigger: Hashable, Sendable, JSON.Coded {
        public var threshold: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(threshold: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil) {
            self.threshold = threshold
        }
    }
}
