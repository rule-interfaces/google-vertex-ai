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
    public struct GoogleCloudAiplatformV1IndexEndpoint: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deployedIndexes")
        public var deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex]?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("enablePrivateServiceConnect")
        public var enablePrivateServiceConnect: Bool?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        public var network: String?
        @Named("privateServiceConnectConfig")
        public var privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig?
        @Named("publicEndpointDomainName")
        public var publicEndpointDomainName: String?
        @Named("publicEndpointEnabled")
        public var publicEndpointEnabled: Bool?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex]? = nil,
            description: String? = nil,
            displayName: String? = nil,
            enablePrivateServiceConnect: Bool? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            network: String? = nil,
            privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig? = nil,
            publicEndpointDomainName: String? = nil,
            publicEndpointEnabled: Bool? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.deployedIndexes = deployedIndexes
            self.description = description
            self.displayName = displayName
            self.enablePrivateServiceConnect = enablePrivateServiceConnect
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.labels = labels
            self.name = name
            self.network = network
            self.privateServiceConnectConfig = privateServiceConnectConfig
            self.publicEndpointDomainName = publicEndpointDomainName
            self.publicEndpointEnabled = publicEndpointEnabled
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
        }
    }
}
