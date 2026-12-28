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
    public struct GoogleCloudAiplatformV1Endpoint: Hashable, Sendable, JSON.Coded {
        @Named("clientConnectionConfig")
        public var clientConnectionConfig: Google.VertexAI.GoogleCloudAiplatformV1ClientConnectionConfig?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dedicatedEndpointDns")
        public var dedicatedEndpointDns: String?
        @Named("dedicatedEndpointEnabled")
        public var dedicatedEndpointEnabled: Bool?
        @Named("deployedModels")
        public var deployedModels: [Google.VertexAI.GoogleCloudAiplatformV1DeployedModel]?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("enablePrivateServiceConnect")
        public var enablePrivateServiceConnect: Bool?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        @Named("gdcConfig")
        public var gdcConfig: Google.VertexAI.GoogleCloudAiplatformV1GdcConfig?
        @Named("genAiAdvancedFeaturesConfig")
        public var genAiAdvancedFeaturesConfig: Google.VertexAI.GoogleCloudAiplatformV1GenAiAdvancedFeaturesConfig?
        public var labels: [String: String]?
        @Named("modelDeploymentMonitoringJob")
        public var modelDeploymentMonitoringJob: String?
        public var name: String?
        public var network: String?
        @Named("predictRequestResponseLoggingConfig")
        public var predictRequestResponseLoggingConfig: Google.VertexAI.GoogleCloudAiplatformV1PredictRequestResponseLoggingConfig?
        @Named("privateServiceConnectConfig")
        public var privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("trafficSplit")
        public var trafficSplit: [String: Int32]?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            clientConnectionConfig: Google.VertexAI.GoogleCloudAiplatformV1ClientConnectionConfig? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dedicatedEndpointDns: String? = nil,
            dedicatedEndpointEnabled: Bool? = nil,
            deployedModels: [Google.VertexAI.GoogleCloudAiplatformV1DeployedModel]? = nil,
            description: String? = nil,
            displayName: String? = nil,
            enablePrivateServiceConnect: Bool? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            gdcConfig: Google.VertexAI.GoogleCloudAiplatformV1GdcConfig? = nil,
            genAiAdvancedFeaturesConfig: Google.VertexAI.GoogleCloudAiplatformV1GenAiAdvancedFeaturesConfig? = nil,
            labels: [String: String]? = nil,
            modelDeploymentMonitoringJob: String? = nil,
            name: String? = nil,
            network: String? = nil,
            predictRequestResponseLoggingConfig: Google.VertexAI.GoogleCloudAiplatformV1PredictRequestResponseLoggingConfig? = nil,
            privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            trafficSplit: [String: Int32]? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.clientConnectionConfig = clientConnectionConfig
            self.createTime = createTime
            self.dedicatedEndpointDns = dedicatedEndpointDns
            self.dedicatedEndpointEnabled = dedicatedEndpointEnabled
            self.deployedModels = deployedModels
            self.description = description
            self.displayName = displayName
            self.enablePrivateServiceConnect = enablePrivateServiceConnect
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.gdcConfig = gdcConfig
            self.genAiAdvancedFeaturesConfig = genAiAdvancedFeaturesConfig
            self.labels = labels
            self.modelDeploymentMonitoringJob = modelDeploymentMonitoringJob
            self.name = name
            self.network = network
            self.predictRequestResponseLoggingConfig = predictRequestResponseLoggingConfig
            self.privateServiceConnectConfig = privateServiceConnectConfig
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.trafficSplit = trafficSplit
            self.updateTime = updateTime
        }
    }
}
