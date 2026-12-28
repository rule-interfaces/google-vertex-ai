public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Index: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deployedIndexes")
        public var deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexRef]?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        @Named("indexStats")
        public var indexStats: Google.VertexAI.GoogleCloudAiplatformV1IndexStats?
        @Named("indexUpdateMethod")
        public var indexUpdateMethod: Google.VertexAI.GoogleCloudAiplatformV1Index.IndexUpdateMethod?
        public var labels: [String: String]?
        public var metadata: JSON?
        @Named("metadataSchemaUri")
        public var metadataSchemaUri: String?
        public var name: String?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexRef]? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            indexStats: Google.VertexAI.GoogleCloudAiplatformV1IndexStats? = nil,
            indexUpdateMethod: Google.VertexAI.GoogleCloudAiplatformV1Index.IndexUpdateMethod? = nil,
            labels: [String: String]? = nil,
            metadata: JSON? = nil,
            metadataSchemaUri: String? = nil,
            name: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.deployedIndexes = deployedIndexes
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.indexStats = indexStats
            self.indexUpdateMethod = indexUpdateMethod
            self.labels = labels
            self.metadata = metadata
            self.metadataSchemaUri = metadataSchemaUri
            self.name = name
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Index.IndexUpdateMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEX_UPDATE_METHOD_UNSPECIFIED": .indexUpdateMethodUnspecified
            case "BATCH_UPDATE": .batchUpdate
            case "STREAM_UPDATE": .streamUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexUpdateMethodUnspecified: "INDEX_UPDATE_METHOD_UNSPECIFIED"
        case .batchUpdate: "BATCH_UPDATE"
        case .streamUpdate: "STREAM_UPDATE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Index {
    public enum IndexUpdateMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexUpdateMethodUnspecified
        case batchUpdate
        case streamUpdate
        case other(String)
    }
}
