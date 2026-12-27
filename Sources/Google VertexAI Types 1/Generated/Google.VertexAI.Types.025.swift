public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ClientConnectionConfig: Hashable, Sendable, JSON.Coded {
        @Named("inferenceTimeout")
        public var inferenceTimeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(inferenceTimeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil) {
            self.inferenceTimeout = inferenceTimeout
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GdcConfig: Hashable, Sendable, JSON.Coded {
        public var zone: String?

        public init(zone: String? = nil) {
            self.zone = zone
        }
    }
}
