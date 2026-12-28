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
    public struct GoogleCloudAiplatformV1PipelineJob: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Google.VertexAI.GoogleRpcStatus?
        @Named("jobDetail")
        public var jobDetail: Google.VertexAI.GoogleCloudAiplatformV1PipelineJobDetail?
        public var labels: [String: String]?
        public var name: String?
        public var network: String?
        @Named("pipelineSpec")
        public var pipelineSpec: [String: JSON]?
        @Named("preflightValidations")
        public var preflightValidations: Bool?
        @Named("pscInterfaceConfig")
        public var pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig?
        @Named("reservedIpRanges")
        public var reservedIpRanges: [String]?
        @Named("runtimeConfig")
        public var runtimeConfig: Google.VertexAI.GoogleCloudAiplatformV1PipelineJobRuntimeConfig?
        @Named("scheduleName")
        public var scheduleName: String?
        @Named("serviceAccount")
        public var serviceAccount: String?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1PipelineJob.State?
        @Named("templateMetadata")
        public var templateMetadata: Google.VertexAI.GoogleCloudAiplatformV1PipelineTemplateMetadata?
        @Named("templateUri")
        public var templateUri: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            jobDetail: Google.VertexAI.GoogleCloudAiplatformV1PipelineJobDetail? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            network: String? = nil,
            pipelineSpec: [String: JSON]? = nil,
            preflightValidations: Bool? = nil,
            pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig? = nil,
            reservedIpRanges: [String]? = nil,
            runtimeConfig: Google.VertexAI.GoogleCloudAiplatformV1PipelineJobRuntimeConfig? = nil,
            scheduleName: String? = nil,
            serviceAccount: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1PipelineJob.State? = nil,
            templateMetadata: Google.VertexAI.GoogleCloudAiplatformV1PipelineTemplateMetadata? = nil,
            templateUri: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.endTime = endTime
            self.error = error
            self.jobDetail = jobDetail
            self.labels = labels
            self.name = name
            self.network = network
            self.pipelineSpec = pipelineSpec
            self.preflightValidations = preflightValidations
            self.pscInterfaceConfig = pscInterfaceConfig
            self.reservedIpRanges = reservedIpRanges
            self.runtimeConfig = runtimeConfig
            self.scheduleName = scheduleName
            self.serviceAccount = serviceAccount
            self.startTime = startTime
            self.state = state
            self.templateMetadata = templateMetadata
            self.templateUri = templateUri
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PipelineJob.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PIPELINE_STATE_UNSPECIFIED": .pipelineStateUnspecified
            case "PIPELINE_STATE_QUEUED": .pipelineStateQueued
            case "PIPELINE_STATE_PENDING": .pipelineStatePending
            case "PIPELINE_STATE_RUNNING": .pipelineStateRunning
            case "PIPELINE_STATE_SUCCEEDED": .pipelineStateSucceeded
            case "PIPELINE_STATE_FAILED": .pipelineStateFailed
            case "PIPELINE_STATE_CANCELLING": .pipelineStateCancelling
            case "PIPELINE_STATE_CANCELLED": .pipelineStateCancelled
            case "PIPELINE_STATE_PAUSED": .pipelineStatePaused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pipelineStateUnspecified: "PIPELINE_STATE_UNSPECIFIED"
        case .pipelineStateQueued: "PIPELINE_STATE_QUEUED"
        case .pipelineStatePending: "PIPELINE_STATE_PENDING"
        case .pipelineStateRunning: "PIPELINE_STATE_RUNNING"
        case .pipelineStateSucceeded: "PIPELINE_STATE_SUCCEEDED"
        case .pipelineStateFailed: "PIPELINE_STATE_FAILED"
        case .pipelineStateCancelling: "PIPELINE_STATE_CANCELLING"
        case .pipelineStateCancelled: "PIPELINE_STATE_CANCELLED"
        case .pipelineStatePaused: "PIPELINE_STATE_PAUSED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PipelineJob {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pipelineStateUnspecified
        case pipelineStateQueued
        case pipelineStatePending
        case pipelineStateRunning
        case pipelineStateSucceeded
        case pipelineStateFailed
        case pipelineStateCancelling
        case pipelineStateCancelled
        case pipelineStatePaused
        case other(String)
    }
}
