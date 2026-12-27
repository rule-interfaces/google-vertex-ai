public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ResourcePoolAutoscalingSpec: Hashable, Sendable, JSON.Coded {
        @Named("maxReplicaCount")
        public var maxReplicaCount: Coder::Coder.Text<Int64>?
        @Named("minReplicaCount")
        public var minReplicaCount: Coder::Coder.Text<Int64>?

        public init(maxReplicaCount: Coder::Coder.Text<Int64>? = nil, minReplicaCount: Coder::Coder.Text<Int64>? = nil) {
            self.maxReplicaCount = maxReplicaCount
            self.minReplicaCount = minReplicaCount
        }
    }
}
