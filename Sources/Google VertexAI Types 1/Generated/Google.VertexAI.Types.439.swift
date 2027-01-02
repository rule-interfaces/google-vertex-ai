public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CustomCodeExecutionResult: Hashable, Sendable, JSON.Coded {
        public var score: Google.ProtocolBuffers.Floating?

        public init(score: Google.ProtocolBuffers.Floating? = nil) {
            self.score = score
        }
    }
}
