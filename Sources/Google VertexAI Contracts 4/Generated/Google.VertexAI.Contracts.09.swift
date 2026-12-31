public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleVertexAIContracts4.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            var evaluations: GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations { get }
            var operations: GoogleVertexAIContracts4.Projects.Locations.Models.Operations { get }
            func deleteVersion(
                projectId: String,
                locationId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.DeleteVersionQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func export(
                projectId: String,
                locationId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.ExportQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.Models.Request.Export
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func getIamPolicy(
                projectId: String,
                locationId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.GetIamPolicyQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func listCheckpoints(
                projectId: String,
                locationId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.ListCheckpointsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListModelVersionCheckpointsResponse
            func listVersions(
                projectId: String,
                locationId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.ListVersionsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListModelVersionsResponse
            func mergeVersionAliases(
                projectId: String,
                locationId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.MergeVersionAliasesQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.Models.Request.MergeVersionAliases
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Model
            func setIamPolicy(
                projectId: String,
                locationId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.SetIamPolicyQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.Models.Request.SetIamPolicy
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func testIamPermissions(
                projectId: String,
                locationId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.TestIamPermissionsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse
            func updateExplanationDataset(
                projectId: String,
                locationId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.UpdateExplanationDatasetQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.Models.Request.UpdateExplanationDataset
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func copy(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.CopyQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.Models.Request.Copy
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Model
            func update(
                projectId: String,
                locationId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.Models.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Model
            func delete(
                projectId: String,
                locationId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListModelsResponse
            func upload(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.UploadQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.Models.Request.Upload
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Copy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models:copy"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Request.CopyQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.Models.Request.Copy.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        \.modelId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        \.modelId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.Models.Request.Update.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        \.modelId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.DeleteVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        HTTP.Segment.Value<String>(ending: ":deleteVersion")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Request.DeleteVersionQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Export: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        HTTP.Segment.Value<String>(ending: ":export")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Request.ExportQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.Models.Request.Export.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Request.GetIamPolicyQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.ListCheckpoints: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        HTTP.Segment.Value<String>(ending: ":listCheckpoints")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Request.ListCheckpointsQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.ListVersions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        HTTP.Segment.Value<String>(ending: ":listVersions")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Request.ListVersionsQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.MergeVersionAliases: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        HTTP.Segment.Value<String>(ending: ":mergeVersionAliases")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Request.MergeVersionAliasesQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.Models.Request.MergeVersionAliases.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.Models.Request.SetIamPolicy.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Request.TestIamPermissionsQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.UpdateExplanationDataset: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        HTTP.Segment.Value<String>(ending: ":updateExplanationDataset")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Request.UpdateExplanationDatasetQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.Models.Request.UpdateExplanationDataset.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models:upload"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Request.UploadQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.Models.Request.Upload.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CopyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Copy: Hashable, Sendable, JSON.Coded {
        @Named("sourceModel")
        public var sourceModel: String
        @Named("customServiceAccount")
        public var customServiceAccount: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("modelId")
        public var modelId: String?
        @Named("parentModel")
        public var parentModel: String?

        public init(
            sourceModel: String,
            customServiceAccount: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            modelId: String? = nil,
            parentModel: String? = nil
        ) {
            self.sourceModel = sourceModel
            self.customServiceAccount = customServiceAccount
            self.encryptionSpec = encryptionSpec
            self.modelId = modelId
            self.parentModel = parentModel
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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
        public var supportedDeploymentResourcesTypes: [GoogleVertexAIContracts4.Projects.Locations.Models.Request.Update.SupportedDeploymentResourcesTypes]?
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
            supportedDeploymentResourcesTypes: [GoogleVertexAIContracts4.Projects.Locations.Models.Request.Update.SupportedDeploymentResourcesTypes]? = nil,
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

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteVersionQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExportQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Export: Hashable, Sendable, JSON.Coded {
        @Named("outputConfig")
        public var outputConfig: Google.VertexAI.GoogleCloudAiplatformV1ExportModelRequestOutputConfig

        public init(outputConfig: Google.VertexAI.GoogleCloudAiplatformV1ExportModelRequestOutputConfig) {
            self.outputConfig = outputConfig
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        @Named("options.requestedPolicyVersion")
        public var optionsRequestedPolicyVersion: Int32?
        public var fields: String?

        public init(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) {
            self.optionsRequestedPolicyVersion = optionsRequestedPolicyVersion
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(
            filter: String? = nil,
            orderBy: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
            fields: String? = nil
        ) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readMask = readMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListCheckpointsQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListVersionsQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(
            filter: String? = nil,
            orderBy: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
            fields: String? = nil
        ) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readMask = readMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MergeVersionAliasesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergeVersionAliases: Hashable, Sendable, JSON.Coded {
        @Named("versionAliases")
        public var versionAliases: [String]

        public init(versionAliases: [String]) {
            self.versionAliases = versionAliases
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.VertexAI.GoogleIamV1Policy

        public init(policy: Google.VertexAI.GoogleIamV1Policy) {
            self.policy = policy
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TestIamPermissionsQuery: Hashable, Sendable, Form.Coded {
        public var permissions: [String]?
        public var fields: String?

        public init(permissions: [String]? = nil, fields: String? = nil) {
            self.permissions = permissions
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateExplanationDatasetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateExplanationDataset: Hashable, Sendable, JSON.Coded {
        public var examples: Google.VertexAI.GoogleCloudAiplatformV1Examples?

        public init(examples: Google.VertexAI.GoogleCloudAiplatformV1Examples? = nil) {
            self.examples = examples
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UploadQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upload: Hashable, Sendable, JSON.Coded {
        public var model: Google.VertexAI.GoogleCloudAiplatformV1Model
        @Named("modelId")
        public var modelId: String?
        @Named("parentModel")
        public var parentModel: String?
        @Named("serviceAccount")
        public var serviceAccount: String?

        @inline(never)
        public init(model: Google.VertexAI.GoogleCloudAiplatformV1Model, modelId: String? = nil, parentModel: String? = nil, serviceAccount: String? = nil) {
            self.model = model
            self.modelId = modelId
            self.parentModel = parentModel
            self.serviceAccount = serviceAccount
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request.Update.SupportedDeploymentResourcesTypes {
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

extension GoogleVertexAIContracts4.Projects.Locations.Models.Request.Update {
    public enum SupportedDeploymentResourcesTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deploymentResourcesTypeUnspecified
        case dedicatedResources
        case automaticResources
        case sharedResources
        case other(String)
    }
}
