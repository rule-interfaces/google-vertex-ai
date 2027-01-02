public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DeployedModelStatus: Hashable, Sendable, JSON.Coded {
        @Named("availableReplicaCount")
        public var availableReplicaCount: Int32?
        @Named("lastUpdateTime")
        public var lastUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?

        public init(availableReplicaCount: Int32? = nil, lastUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, message: String? = nil) {
            self.availableReplicaCount = availableReplicaCount
            self.lastUpdateTime = lastUpdateTime
            self.message = message
        }
    }
}
