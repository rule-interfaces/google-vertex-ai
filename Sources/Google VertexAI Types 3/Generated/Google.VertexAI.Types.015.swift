public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagCorpus: Hashable, Sendable, JSON.Coded {
        @Named("corpusStatus")
        public var corpusStatus: Google.VertexAI.GoogleCloudAiplatformV1CorpusStatus?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var name: String?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("vectorDbConfig")
        public var vectorDbConfig: Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfig?
        @Named("vertexAiSearchConfig")
        public var vertexAiSearchConfig: Google.VertexAI.GoogleCloudAiplatformV1VertexAiSearchConfig?

        public init(
            corpusStatus: Google.VertexAI.GoogleCloudAiplatformV1CorpusStatus? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            name: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            vectorDbConfig: Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfig? = nil,
            vertexAiSearchConfig: Google.VertexAI.GoogleCloudAiplatformV1VertexAiSearchConfig? = nil
        ) {
            self.corpusStatus = corpusStatus
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.name = name
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
            self.vectorDbConfig = vectorDbConfig
            self.vertexAiSearchConfig = vertexAiSearchConfig
        }
    }
}
