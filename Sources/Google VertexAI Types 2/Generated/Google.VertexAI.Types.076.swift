public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Memory: Hashable, Sendable, JSON.Coded {
        public var context: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("disableMemoryRevisions")
        public var disableMemoryRevisions: Bool?
        @Named("displayName")
        public var displayName: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fact: String?
        public var metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]?
        public var name: String?
        @Named("revisionExpireTime")
        public var revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("revisionLabels")
        public var revisionLabels: [String: String]?
        @Named("revisionTtl")
        public var revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var scope: [String: String]?
        public var topics: [Google.VertexAI.GoogleCloudAiplatformV1MemoryTopicId]?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            context: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            disableMemoryRevisions: Bool? = nil,
            displayName: String? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fact: String? = nil,
            metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]? = nil,
            name: String? = nil,
            revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revisionLabels: [String: String]? = nil,
            revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            scope: [String: String]? = nil,
            topics: [Google.VertexAI.GoogleCloudAiplatformV1MemoryTopicId]? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.context = context
            self.createTime = createTime
            self.description = description
            self.disableMemoryRevisions = disableMemoryRevisions
            self.displayName = displayName
            self.expireTime = expireTime
            self.fact = fact
            self.metadata = metadata
            self.name = name
            self.revisionExpireTime = revisionExpireTime
            self.revisionLabels = revisionLabels
            self.revisionTtl = revisionTtl
            self.scope = scope
            self.topics = topics
            self.ttl = ttl
            self.updateTime = updateTime
        }
    }
}
