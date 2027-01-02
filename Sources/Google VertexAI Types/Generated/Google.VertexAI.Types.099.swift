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
    public struct GoogleCloudAiplatformV1Model: Hashable, Sendable, JSON.Coded {
        @Named("artifactUri")
        public var artifactUri: String?
        @Named("baseModelSource")
        public var baseModelSource: Google.VertexAI.GoogleCloudAiplatformV1ModelBaseModelSource?
        public var checkpoints: [Google.VertexAI.GoogleCloudAiplatformV1Checkpoint]?
        @Named("containerSpec")
        public var containerSpec: Google.VertexAI.GoogleCloudAiplatformV1ModelContainerSpec?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataStats")
        public var dataStats: Google.VertexAI.GoogleCloudAiplatformV1ModelDataStats?
        @Named("defaultCheckpointId")
        public var defaultCheckpointId: String?
        @Named("deployedModels")
        public var deployedModels: [Google.VertexAI.GoogleCloudAiplatformV1DeployedModelRef]?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        @Named("explanationSpec")
        public var explanationSpec: Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpec?
        public var labels: [String: String]?
        public var metadata: JSON?
        @Named("metadataArtifact")
        public var metadataArtifact: String?
        @Named("metadataSchemaUri")
        public var metadataSchemaUri: String?
        @Named("modelSourceInfo")
        public var modelSourceInfo: Google.VertexAI.GoogleCloudAiplatformV1ModelSourceInfo?
        public var name: String?
        @Named("originalModelInfo")
        public var originalModelInfo: Google.VertexAI.GoogleCloudAiplatformV1ModelOriginalModelInfo?
        @Named("pipelineJob")
        public var pipelineJob: String?
        @Named("predictSchemata")
        public var predictSchemata: Google.VertexAI.GoogleCloudAiplatformV1PredictSchemata?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("supportedDeploymentResourcesTypes")
        public var supportedDeploymentResourcesTypes: [Google.VertexAI.GoogleCloudAiplatformV1Model.SupportedDeploymentResourcesTypes]?
        @Named("supportedExportFormats")
        public var supportedExportFormats: [Google.VertexAI.GoogleCloudAiplatformV1ModelExportFormat]?
        @Named("supportedInputStorageFormats")
        public var supportedInputStorageFormats: [String]?
        @Named("supportedOutputStorageFormats")
        public var supportedOutputStorageFormats: [String]?
        @Named("trainingPipeline")
        public var trainingPipeline: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("versionAliases")
        public var versionAliases: [String]?
        @Named("versionCreateTime")
        public var versionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("versionDescription")
        public var versionDescription: String?
        @Named("versionId")
        public var versionId: String?
        @Named("versionUpdateTime")
        public var versionUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            artifactUri: String? = nil,
            baseModelSource: Google.VertexAI.GoogleCloudAiplatformV1ModelBaseModelSource? = nil,
            checkpoints: [Google.VertexAI.GoogleCloudAiplatformV1Checkpoint]? = nil,
            containerSpec: Google.VertexAI.GoogleCloudAiplatformV1ModelContainerSpec? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataStats: Google.VertexAI.GoogleCloudAiplatformV1ModelDataStats? = nil,
            defaultCheckpointId: String? = nil,
            deployedModels: [Google.VertexAI.GoogleCloudAiplatformV1DeployedModelRef]? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            explanationSpec: Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpec? = nil,
            labels: [String: String]? = nil,
            metadata: JSON? = nil,
            metadataArtifact: String? = nil,
            metadataSchemaUri: String? = nil,
            modelSourceInfo: Google.VertexAI.GoogleCloudAiplatformV1ModelSourceInfo? = nil,
            name: String? = nil,
            originalModelInfo: Google.VertexAI.GoogleCloudAiplatformV1ModelOriginalModelInfo? = nil,
            pipelineJob: String? = nil,
            predictSchemata: Google.VertexAI.GoogleCloudAiplatformV1PredictSchemata? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            supportedDeploymentResourcesTypes: [Google.VertexAI.GoogleCloudAiplatformV1Model.SupportedDeploymentResourcesTypes]? = nil,
            supportedExportFormats: [Google.VertexAI.GoogleCloudAiplatformV1ModelExportFormat]? = nil,
            supportedInputStorageFormats: [String]? = nil,
            supportedOutputStorageFormats: [String]? = nil,
            trainingPipeline: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            versionAliases: [String]? = nil,
            versionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            versionDescription: String? = nil,
            versionId: String? = nil,
            versionUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.artifactUri = artifactUri
            self.baseModelSource = baseModelSource
            self.checkpoints = checkpoints
            self.containerSpec = containerSpec
            self.createTime = createTime
            self.dataStats = dataStats
            self.defaultCheckpointId = defaultCheckpointId
            self.deployedModels = deployedModels
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.explanationSpec = explanationSpec
            self.labels = labels
            self.metadata = metadata
            self.metadataArtifact = metadataArtifact
            self.metadataSchemaUri = metadataSchemaUri
            self.modelSourceInfo = modelSourceInfo
            self.name = name
            self.originalModelInfo = originalModelInfo
            self.pipelineJob = pipelineJob
            self.predictSchemata = predictSchemata
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.supportedDeploymentResourcesTypes = supportedDeploymentResourcesTypes
            self.supportedExportFormats = supportedExportFormats
            self.supportedInputStorageFormats = supportedInputStorageFormats
            self.supportedOutputStorageFormats = supportedOutputStorageFormats
            self.trainingPipeline = trainingPipeline
            self.updateTime = updateTime
            self.versionAliases = versionAliases
            self.versionCreateTime = versionCreateTime
            self.versionDescription = versionDescription
            self.versionId = versionId
            self.versionUpdateTime = versionUpdateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Model.SupportedDeploymentResourcesTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEPLOYMENT_RESOURCES_TYPE_UNSPECIFIED": .deploymentResourcesTypeUnspecified
            case "DEDICATED_RESOURCES": .dedicatedResources
            case "AUTOMATIC_RESOURCES": .automaticResources
            case "SHARED_RESOURCES": .sharedResources
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deploymentResourcesTypeUnspecified: "DEPLOYMENT_RESOURCES_TYPE_UNSPECIFIED"
        case .dedicatedResources: "DEDICATED_RESOURCES"
        case .automaticResources: "AUTOMATIC_RESOURCES"
        case .sharedResources: "SHARED_RESOURCES"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Model {
    public enum SupportedDeploymentResourcesTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deploymentResourcesTypeUnspecified
        case dedicatedResources
        case automaticResources
        case sharedResources
        case other(String)
    }
}
