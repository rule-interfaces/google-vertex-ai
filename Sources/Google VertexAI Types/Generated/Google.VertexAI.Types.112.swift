public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookExecutionJob: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("customEnvironmentSpec")
        public var customEnvironmentSpec: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobCustomEnvironmentSpec?
        @Named("dataformRepositorySource")
        public var dataformRepositorySource: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobDataformRepositorySource?
        @Named("directNotebookSource")
        public var directNotebookSource: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobDirectNotebookSource?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("executionTimeout")
        public var executionTimeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("executionUser")
        public var executionUser: String?
        @Named("gcsNotebookSource")
        public var gcsNotebookSource: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobGcsNotebookSource?
        @Named("gcsOutputUri")
        public var gcsOutputUri: String?
        @Named("jobState")
        public var jobState: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJob.JobState?
        @Named("kernelName")
        public var kernelName: String?
        public var labels: [String: String]?
        public var name: String?
        @Named("notebookRuntimeTemplateResourceName")
        public var notebookRuntimeTemplateResourceName: String?
        @Named("scheduleResourceName")
        public var scheduleResourceName: String?
        @Named("serviceAccount")
        public var serviceAccount: String?
        public var status: Google.VertexAI.GoogleRpcStatus?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("workbenchRuntime")
        public var workbenchRuntime: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobWorkbenchRuntime?

        @inline(never)
        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customEnvironmentSpec: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobCustomEnvironmentSpec? = nil,
            dataformRepositorySource: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobDataformRepositorySource? = nil,
            directNotebookSource: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobDirectNotebookSource? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            executionTimeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            executionUser: String? = nil,
            gcsNotebookSource: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobGcsNotebookSource? = nil,
            gcsOutputUri: String? = nil,
            jobState: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJob.JobState? = nil,
            kernelName: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            notebookRuntimeTemplateResourceName: String? = nil,
            scheduleResourceName: String? = nil,
            serviceAccount: String? = nil,
            status: Google.VertexAI.GoogleRpcStatus? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            workbenchRuntime: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobWorkbenchRuntime? = nil
        ) {
            self.createTime = createTime
            self.customEnvironmentSpec = customEnvironmentSpec
            self.dataformRepositorySource = dataformRepositorySource
            self.directNotebookSource = directNotebookSource
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.executionTimeout = executionTimeout
            self.executionUser = executionUser
            self.gcsNotebookSource = gcsNotebookSource
            self.gcsOutputUri = gcsOutputUri
            self.jobState = jobState
            self.kernelName = kernelName
            self.labels = labels
            self.name = name
            self.notebookRuntimeTemplateResourceName = notebookRuntimeTemplateResourceName
            self.scheduleResourceName = scheduleResourceName
            self.serviceAccount = serviceAccount
            self.status = status
            self.updateTime = updateTime
            self.workbenchRuntime = workbenchRuntime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJob.JobState {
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

extension Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJob {
    public enum JobState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
