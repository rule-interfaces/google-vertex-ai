public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MetadataStore: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataplexConfig")
        public var dataplexConfig: Google.VertexAI.GoogleCloudAiplatformV1MetadataStoreDataplexConfig?
        public var description: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var name: String?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1MetadataStoreMetadataStoreState?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataplexConfig: Google.VertexAI.GoogleCloudAiplatformV1MetadataStoreDataplexConfig? = nil,
            description: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            name: String? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1MetadataStoreMetadataStoreState? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.dataplexConfig = dataplexConfig
            self.description = description
            self.encryptionSpec = encryptionSpec
            self.name = name
            self.state = state
            self.updateTime = updateTime
        }
    }
}
