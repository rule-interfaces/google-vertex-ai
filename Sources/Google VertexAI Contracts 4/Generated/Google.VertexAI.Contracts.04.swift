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
    public struct ModelDeploymentMonitoringJobs: ModelDeploymentMonitoringJobs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations { get }
            func pause(projectId: String, locationId: String, modelDeploymentMonitoringJobId: String, _ request: JSON) async throws(Google.VertexAI.Failure)
            func resume(projectId: String, locationId: String, modelDeploymentMonitoringJobId: String, _ request: JSON) async throws(Google.VertexAI.Failure)
            func searchModelDeploymentMonitoringStatsAnomalies(
                projectId: String,
                locationId: String,
                modelDeploymentMonitoringJobId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.SearchModelDeploymentMonitoringStatsAnomaliesQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.SearchModelDeploymentMonitoringStatsAnomalies
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SearchModelDeploymentMonitoringStatsAnomaliesResponse
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListModelDeploymentMonitoringJobsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.CreateQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJob
            func get(
                projectId: String,
                locationId: String,
                modelDeploymentMonitoringJobId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJob
            func update(
                projectId: String,
                locationId: String,
                modelDeploymentMonitoringJobId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                modelDeploymentMonitoringJobId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "modelDeploymentMonitoringJobs"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "modelDeploymentMonitoringJobs"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "modelDeploymentMonitoringJobs"
        \.modelDeploymentMonitoringJobId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "modelDeploymentMonitoringJobs"
        \.modelDeploymentMonitoringJobId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "modelDeploymentMonitoringJobs"
        \.modelDeploymentMonitoringJobId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Pause: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "modelDeploymentMonitoringJobs"
        HTTP.Segment.Value<String>(ending: ":pause")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Resume: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "modelDeploymentMonitoringJobs"
        HTTP.Segment.Value<String>(ending: ":resume")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.SearchModelDeploymentMonitoringStatsAnomalies: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "modelDeploymentMonitoringJobs"
        HTTP.Segment.Value<String>(ending: ":searchModelDeploymentMonitoringStatsAnomalies")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.SearchModelDeploymentMonitoringStatsAnomaliesQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.SearchModelDeploymentMonitoringStatsAnomalies.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readMask = readMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("analysisInstanceSchemaUri")
        public var analysisInstanceSchemaUri: String?
        @Named("bigqueryTables")
        public var bigqueryTables: [Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable]?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("enableMonitoringPipelineLogs")
        public var enableMonitoringPipelineLogs: Bool?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var endpoint: String?
        public var error: Google.VertexAI.GoogleRpcStatus?
        public var labels: [String: String]?
        @Named("latestMonitoringPipelineMetadata")
        public var latestMonitoringPipelineMetadata: Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJobLatestMonitoringPipelineMetadata?
        @Named("logTtl")
        public var logTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("loggingSamplingStrategy")
        public var loggingSamplingStrategy: Google.VertexAI.GoogleCloudAiplatformV1SamplingStrategy?
        @Named("modelDeploymentMonitoringObjectiveConfigs")
        public var modelDeploymentMonitoringObjectiveConfigs: [Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringObjectiveConfig]?
        @Named("modelDeploymentMonitoringScheduleConfig")
        public var modelDeploymentMonitoringScheduleConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringScheduleConfig?
        @Named("modelMonitoringAlertConfig")
        public var modelMonitoringAlertConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringAlertConfig?
        public var name: String?
        @Named("nextScheduleTime")
        public var nextScheduleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("predictInstanceSchemaUri")
        public var predictInstanceSchemaUri: String?
        @Named("samplePredictInstance")
        public var samplePredictInstance: JSON?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("scheduleState")
        public var scheduleState: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create.ScheduleState?
        public var state: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create.State?
        @Named("statsAnomaliesBaseDirectory")
        public var statsAnomaliesBaseDirectory: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            analysisInstanceSchemaUri: String? = nil,
            bigqueryTables: [Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable]? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            enableMonitoringPipelineLogs: Bool? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            endpoint: String? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            labels: [String: String]? = nil,
            latestMonitoringPipelineMetadata: Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJobLatestMonitoringPipelineMetadata? = nil,
            logTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            loggingSamplingStrategy: Google.VertexAI.GoogleCloudAiplatformV1SamplingStrategy? = nil,
            modelDeploymentMonitoringObjectiveConfigs: [Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringObjectiveConfig]? = nil,
            modelDeploymentMonitoringScheduleConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringScheduleConfig? = nil,
            modelMonitoringAlertConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringAlertConfig? = nil,
            name: String? = nil,
            nextScheduleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            predictInstanceSchemaUri: String? = nil,
            samplePredictInstance: JSON? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            scheduleState: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create.ScheduleState? = nil,
            state: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create.State? = nil,
            statsAnomaliesBaseDirectory: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.analysisInstanceSchemaUri = analysisInstanceSchemaUri
            self.bigqueryTables = bigqueryTables
            self.createTime = createTime
            self.displayName = displayName
            self.enableMonitoringPipelineLogs = enableMonitoringPipelineLogs
            self.encryptionSpec = encryptionSpec
            self.endpoint = endpoint
            self.error = error
            self.labels = labels
            self.latestMonitoringPipelineMetadata = latestMonitoringPipelineMetadata
            self.logTtl = logTtl
            self.loggingSamplingStrategy = loggingSamplingStrategy
            self.modelDeploymentMonitoringObjectiveConfigs = modelDeploymentMonitoringObjectiveConfigs
            self.modelDeploymentMonitoringScheduleConfig = modelDeploymentMonitoringScheduleConfig
            self.modelMonitoringAlertConfig = modelMonitoringAlertConfig
            self.name = name
            self.nextScheduleTime = nextScheduleTime
            self.predictInstanceSchemaUri = predictInstanceSchemaUri
            self.samplePredictInstance = samplePredictInstance
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.scheduleState = scheduleState
            self.state = state
            self.statsAnomaliesBaseDirectory = statsAnomaliesBaseDirectory
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request {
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

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("analysisInstanceSchemaUri")
        public var analysisInstanceSchemaUri: String?
        @Named("bigqueryTables")
        public var bigqueryTables: [Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable]?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("enableMonitoringPipelineLogs")
        public var enableMonitoringPipelineLogs: Bool?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var endpoint: String?
        public var error: Google.VertexAI.GoogleRpcStatus?
        public var labels: [String: String]?
        @Named("latestMonitoringPipelineMetadata")
        public var latestMonitoringPipelineMetadata: Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJobLatestMonitoringPipelineMetadata?
        @Named("logTtl")
        public var logTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("loggingSamplingStrategy")
        public var loggingSamplingStrategy: Google.VertexAI.GoogleCloudAiplatformV1SamplingStrategy?
        @Named("modelDeploymentMonitoringObjectiveConfigs")
        public var modelDeploymentMonitoringObjectiveConfigs: [Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringObjectiveConfig]?
        @Named("modelDeploymentMonitoringScheduleConfig")
        public var modelDeploymentMonitoringScheduleConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringScheduleConfig?
        @Named("modelMonitoringAlertConfig")
        public var modelMonitoringAlertConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringAlertConfig?
        public var name: String?
        @Named("nextScheduleTime")
        public var nextScheduleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("predictInstanceSchemaUri")
        public var predictInstanceSchemaUri: String?
        @Named("samplePredictInstance")
        public var samplePredictInstance: JSON?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("scheduleState")
        public var scheduleState: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update.ScheduleState?
        public var state: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update.State?
        @Named("statsAnomaliesBaseDirectory")
        public var statsAnomaliesBaseDirectory: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            analysisInstanceSchemaUri: String? = nil,
            bigqueryTables: [Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable]? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            enableMonitoringPipelineLogs: Bool? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            endpoint: String? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            labels: [String: String]? = nil,
            latestMonitoringPipelineMetadata: Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJobLatestMonitoringPipelineMetadata? = nil,
            logTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            loggingSamplingStrategy: Google.VertexAI.GoogleCloudAiplatformV1SamplingStrategy? = nil,
            modelDeploymentMonitoringObjectiveConfigs: [Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringObjectiveConfig]? = nil,
            modelDeploymentMonitoringScheduleConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringScheduleConfig? = nil,
            modelMonitoringAlertConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringAlertConfig? = nil,
            name: String? = nil,
            nextScheduleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            predictInstanceSchemaUri: String? = nil,
            samplePredictInstance: JSON? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            scheduleState: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update.ScheduleState? = nil,
            state: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update.State? = nil,
            statsAnomaliesBaseDirectory: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.analysisInstanceSchemaUri = analysisInstanceSchemaUri
            self.bigqueryTables = bigqueryTables
            self.createTime = createTime
            self.displayName = displayName
            self.enableMonitoringPipelineLogs = enableMonitoringPipelineLogs
            self.encryptionSpec = encryptionSpec
            self.endpoint = endpoint
            self.error = error
            self.labels = labels
            self.latestMonitoringPipelineMetadata = latestMonitoringPipelineMetadata
            self.logTtl = logTtl
            self.loggingSamplingStrategy = loggingSamplingStrategy
            self.modelDeploymentMonitoringObjectiveConfigs = modelDeploymentMonitoringObjectiveConfigs
            self.modelDeploymentMonitoringScheduleConfig = modelDeploymentMonitoringScheduleConfig
            self.modelMonitoringAlertConfig = modelMonitoringAlertConfig
            self.name = name
            self.nextScheduleTime = nextScheduleTime
            self.predictInstanceSchemaUri = predictInstanceSchemaUri
            self.samplePredictInstance = samplePredictInstance
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.scheduleState = scheduleState
            self.state = state
            self.statsAnomaliesBaseDirectory = statsAnomaliesBaseDirectory
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchModelDeploymentMonitoringStatsAnomaliesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchModelDeploymentMonitoringStatsAnomalies: Hashable, Sendable, JSON.Coded {
        @Named("deployedModelId")
        public var deployedModelId: String
        public var objectives: [Google.VertexAI.GoogleCloudAiplatformV1SearchModelDeploymentMonitoringStatsAnomaliesRequestStatsAnomaliesObjective]
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("featureDisplayName")
        public var featureDisplayName: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            deployedModelId: String,
            objectives: [Google.VertexAI.GoogleCloudAiplatformV1SearchModelDeploymentMonitoringStatsAnomaliesRequestStatsAnomaliesObjective],
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            featureDisplayName: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.deployedModelId = deployedModelId
            self.objectives = objectives
            self.endTime = endTime
            self.featureDisplayName = featureDisplayName
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.startTime = startTime
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create.ScheduleState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MONITORING_SCHEDULE_STATE_UNSPECIFIED": .monitoringScheduleStateUnspecified
            case "PENDING": .pending
            case "OFFLINE": .offline
            case "RUNNING": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monitoringScheduleStateUnspecified: "MONITORING_SCHEDULE_STATE_UNSPECIFIED"
        case .pending: "PENDING"
        case .offline: "OFFLINE"
        case .running: "RUNNING"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JOB_STATE_UNSPECIFIED": .jobStateUnspecified
            case "JOB_STATE_QUEUED": .jobStateQueued
            case "JOB_STATE_PENDING": .jobStatePending
            case "JOB_STATE_RUNNING": .jobStateRunning
            case "JOB_STATE_SUCCEEDED": .jobStateSucceeded
            case "JOB_STATE_FAILED": .jobStateFailed
            case "JOB_STATE_CANCELLING": .jobStateCancelling
            case "JOB_STATE_CANCELLED": .jobStateCancelled
            case "JOB_STATE_PAUSED": .jobStatePaused
            case "JOB_STATE_EXPIRED": .jobStateExpired
            case "JOB_STATE_UPDATING": .jobStateUpdating
            case "JOB_STATE_PARTIALLY_SUCCEEDED": .jobStatePartiallySucceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jobStateUnspecified: "JOB_STATE_UNSPECIFIED"
        case .jobStateQueued: "JOB_STATE_QUEUED"
        case .jobStatePending: "JOB_STATE_PENDING"
        case .jobStateRunning: "JOB_STATE_RUNNING"
        case .jobStateSucceeded: "JOB_STATE_SUCCEEDED"
        case .jobStateFailed: "JOB_STATE_FAILED"
        case .jobStateCancelling: "JOB_STATE_CANCELLING"
        case .jobStateCancelled: "JOB_STATE_CANCELLED"
        case .jobStatePaused: "JOB_STATE_PAUSED"
        case .jobStateExpired: "JOB_STATE_EXPIRED"
        case .jobStateUpdating: "JOB_STATE_UPDATING"
        case .jobStatePartiallySucceeded: "JOB_STATE_PARTIALLY_SUCCEEDED"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create {
    public enum ScheduleState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monitoringScheduleStateUnspecified
        case pending
        case offline
        case running
        case other(String)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jobStateUnspecified
        case jobStateQueued
        case jobStatePending
        case jobStateRunning
        case jobStateSucceeded
        case jobStateFailed
        case jobStateCancelling
        case jobStateCancelled
        case jobStatePaused
        case jobStateExpired
        case jobStateUpdating
        case jobStatePartiallySucceeded
        case other(String)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update.ScheduleState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MONITORING_SCHEDULE_STATE_UNSPECIFIED": .monitoringScheduleStateUnspecified
            case "PENDING": .pending
            case "OFFLINE": .offline
            case "RUNNING": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monitoringScheduleStateUnspecified: "MONITORING_SCHEDULE_STATE_UNSPECIFIED"
        case .pending: "PENDING"
        case .offline: "OFFLINE"
        case .running: "RUNNING"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JOB_STATE_UNSPECIFIED": .jobStateUnspecified
            case "JOB_STATE_QUEUED": .jobStateQueued
            case "JOB_STATE_PENDING": .jobStatePending
            case "JOB_STATE_RUNNING": .jobStateRunning
            case "JOB_STATE_SUCCEEDED": .jobStateSucceeded
            case "JOB_STATE_FAILED": .jobStateFailed
            case "JOB_STATE_CANCELLING": .jobStateCancelling
            case "JOB_STATE_CANCELLED": .jobStateCancelled
            case "JOB_STATE_PAUSED": .jobStatePaused
            case "JOB_STATE_EXPIRED": .jobStateExpired
            case "JOB_STATE_UPDATING": .jobStateUpdating
            case "JOB_STATE_PARTIALLY_SUCCEEDED": .jobStatePartiallySucceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jobStateUnspecified: "JOB_STATE_UNSPECIFIED"
        case .jobStateQueued: "JOB_STATE_QUEUED"
        case .jobStatePending: "JOB_STATE_PENDING"
        case .jobStateRunning: "JOB_STATE_RUNNING"
        case .jobStateSucceeded: "JOB_STATE_SUCCEEDED"
        case .jobStateFailed: "JOB_STATE_FAILED"
        case .jobStateCancelling: "JOB_STATE_CANCELLING"
        case .jobStateCancelled: "JOB_STATE_CANCELLED"
        case .jobStatePaused: "JOB_STATE_PAUSED"
        case .jobStateExpired: "JOB_STATE_EXPIRED"
        case .jobStateUpdating: "JOB_STATE_UPDATING"
        case .jobStatePartiallySucceeded: "JOB_STATE_PARTIALLY_SUCCEEDED"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update {
    public enum ScheduleState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monitoringScheduleStateUnspecified
        case pending
        case offline
        case running
        case other(String)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jobStateUnspecified
        case jobStateQueued
        case jobStatePending
        case jobStateRunning
        case jobStateSucceeded
        case jobStateFailed
        case jobStateCancelling
        case jobStateCancelled
        case jobStatePaused
        case jobStateExpired
        case jobStateUpdating
        case jobStatePartiallySucceeded
        case other(String)
    }
}
