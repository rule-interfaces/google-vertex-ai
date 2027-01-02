public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrajectoryAnyOrderMatchMetricValue: Hashable, Sendable, JSON.Coded {
        public var score: Google.ProtocolBuffers.Floating?

        public init(score: Google.ProtocolBuffers.Floating? = nil) {
            self.score = score
        }
    }
}
