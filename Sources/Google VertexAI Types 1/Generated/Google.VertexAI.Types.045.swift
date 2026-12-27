public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Context: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var etag: String?
        public var labels: [String: String]?
        public var metadata: [String: JSON]?
        public var name: String?
        @Named("parentContexts")
        public var parentContexts: [String]?
        @Named("schemaTitle")
        public var schemaTitle: String?
        @Named("schemaVersion")
        public var schemaVersion: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            metadata: [String: JSON]? = nil,
            name: String? = nil,
            parentContexts: [String]? = nil,
            schemaTitle: String? = nil,
            schemaVersion: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.etag = etag
            self.labels = labels
            self.metadata = metadata
            self.name = name
            self.parentContexts = parentContexts
            self.schemaTitle = schemaTitle
            self.schemaVersion = schemaVersion
            self.updateTime = updateTime
        }
    }
}
