public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Dataset: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataItemCount")
        public var dataItemCount: Coder::Coder.Text<Int64>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        public var labels: [String: String]?
        public var metadata: JSON?
        @Named("metadataArtifact")
        public var metadataArtifact: String?
        @Named("metadataSchemaUri")
        public var metadataSchemaUri: String?
        @Named("modelReference")
        public var modelReference: String?
        public var name: String?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("savedQueries")
        public var savedQueries: [Google.VertexAI.GoogleCloudAiplatformV1SavedQuery]?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataItemCount: Coder::Coder.Text<Int64>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            metadata: JSON? = nil,
            metadataArtifact: String? = nil,
            metadataSchemaUri: String? = nil,
            modelReference: String? = nil,
            name: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            savedQueries: [Google.VertexAI.GoogleCloudAiplatformV1SavedQuery]? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.dataItemCount = dataItemCount
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.labels = labels
            self.metadata = metadata
            self.metadataArtifact = metadataArtifact
            self.metadataSchemaUri = metadataSchemaUri
            self.modelReference = modelReference
            self.name = name
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.savedQueries = savedQueries
            self.updateTime = updateTime
        }
    }
}
