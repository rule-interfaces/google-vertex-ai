public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookIdleShutdownConfig: Hashable, Sendable, JSON.Coded {
        @Named("idleShutdownDisabled")
        public var idleShutdownDisabled: Bool?
        @Named("idleTimeout")
        public var idleTimeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(idleShutdownDisabled: Bool? = nil, idleTimeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil) {
            self.idleShutdownDisabled = idleShutdownDisabled
            self.idleTimeout = idleTimeout
        }
    }
}
