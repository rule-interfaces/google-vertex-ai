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
    public struct GoogleCloudAiplatformV1DeployedModel: Hashable, Sendable, JSON.Coded {
        @Named("automaticResources")
        public var automaticResources: Google.VertexAI.GoogleCloudAiplatformV1AutomaticResources?
        @Named("checkpointId")
        public var checkpointId: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dedicatedResources")
        public var dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1DedicatedResources?
        @Named("disableContainerLogging")
        public var disableContainerLogging: Bool?
        @Named("disableExplanations")
        public var disableExplanations: Bool?
        @Named("displayName")
        public var displayName: String?
        @Named("enableAccessLogging")
        public var enableAccessLogging: Bool?
        @Named("explanationSpec")
        public var explanationSpec: Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpec?
        @Named("fasterDeploymentConfig")
        public var fasterDeploymentConfig: Google.VertexAI.GoogleCloudAiplatformV1FasterDeploymentConfig?
        @Named("gdcConnectedModel")
        public var gdcConnectedModel: String?
        public var id: String?
        public var model: String?
        @Named("modelVersionId")
        public var modelVersionId: String?
        @Named("privateEndpoints")
        public var privateEndpoints: Google.VertexAI.GoogleCloudAiplatformV1PrivateEndpoints?
        @Named("serviceAccount")
        public var serviceAccount: String?
        @Named("sharedResources")
        public var sharedResources: String?
        @Named("speculativeDecodingSpec")
        public var speculativeDecodingSpec: Google.VertexAI.GoogleCloudAiplatformV1SpeculativeDecodingSpec?
        public var status: Google.VertexAI.GoogleCloudAiplatformV1DeployedModelStatus?
        @Named("systemLabels")
        public var systemLabels: [String: String]?

        @inline(never)
        public init(
            automaticResources: Google.VertexAI.GoogleCloudAiplatformV1AutomaticResources? = nil,
            checkpointId: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1DedicatedResources? = nil,
            disableContainerLogging: Bool? = nil,
            disableExplanations: Bool? = nil,
            displayName: String? = nil,
            enableAccessLogging: Bool? = nil,
            explanationSpec: Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpec? = nil,
            fasterDeploymentConfig: Google.VertexAI.GoogleCloudAiplatformV1FasterDeploymentConfig? = nil,
            gdcConnectedModel: String? = nil,
            id: String? = nil,
            model: String? = nil,
            modelVersionId: String? = nil,
            privateEndpoints: Google.VertexAI.GoogleCloudAiplatformV1PrivateEndpoints? = nil,
            serviceAccount: String? = nil,
            sharedResources: String? = nil,
            speculativeDecodingSpec: Google.VertexAI.GoogleCloudAiplatformV1SpeculativeDecodingSpec? = nil,
            status: Google.VertexAI.GoogleCloudAiplatformV1DeployedModelStatus? = nil,
            systemLabels: [String: String]? = nil
        ) {
            self.automaticResources = automaticResources
            self.checkpointId = checkpointId
            self.createTime = createTime
            self.dedicatedResources = dedicatedResources
            self.disableContainerLogging = disableContainerLogging
            self.disableExplanations = disableExplanations
            self.displayName = displayName
            self.enableAccessLogging = enableAccessLogging
            self.explanationSpec = explanationSpec
            self.fasterDeploymentConfig = fasterDeploymentConfig
            self.gdcConnectedModel = gdcConnectedModel
            self.id = id
            self.model = model
            self.modelVersionId = modelVersionId
            self.privateEndpoints = privateEndpoints
            self.serviceAccount = serviceAccount
            self.sharedResources = sharedResources
            self.speculativeDecodingSpec = speculativeDecodingSpec
            self.status = status
            self.systemLabels = systemLabels
        }
    }
}
