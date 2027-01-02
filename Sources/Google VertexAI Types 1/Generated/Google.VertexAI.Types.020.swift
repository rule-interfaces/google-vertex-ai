import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ResourcesConsumed: Hashable, Sendable, JSON.Coded {
        @Named("replicaHours")
        public var replicaHours: Google.ProtocolBuffers.Floating?

        public init(replicaHours: Google.ProtocolBuffers.Floating? = nil) {
            self.replicaHours = replicaHours
        }
    }
}
