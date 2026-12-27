public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Session: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var labels: [String: String]?
        public var name: String?
        @Named("sessionState")
        public var sessionState: [String: JSON]?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("userId")
        public var userId: String?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            sessionState: [String: JSON]? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userId: String? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.expireTime = expireTime
            self.labels = labels
            self.name = name
            self.sessionState = sessionState
            self.ttl = ttl
            self.updateTime = updateTime
            self.userId = userId
        }
    }
}
