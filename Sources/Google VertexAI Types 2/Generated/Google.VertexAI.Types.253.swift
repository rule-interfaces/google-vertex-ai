public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PipelineTaskDetail: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Google.VertexAI.GoogleRpcStatus?
        public var execution: Google.VertexAI.GoogleCloudAiplatformV1Execution?
        @Named("executorDetail")
        public var executorDetail: Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskExecutorDetail?
        public var inputs: [String: Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetailArtifactList]?
        public var outputs: [String: Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetailArtifactList]?
        @Named("parentTaskId")
        public var parentTaskId: Coder::Coder.Text<Int64>?
        @Named("pipelineTaskStatus")
        public var pipelineTaskStatus: [Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetailPipelineTaskStatus]?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetail.State?
        @Named("taskId")
        public var taskId: Coder::Coder.Text<Int64>?
        @Named("taskName")
        public var taskName: String?
        @Named("taskUniqueName")
        public var taskUniqueName: String?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            execution: Google.VertexAI.GoogleCloudAiplatformV1Execution? = nil,
            executorDetail: Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskExecutorDetail? = nil,
            inputs: [String: Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetailArtifactList]? = nil,
            outputs: [String: Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetailArtifactList]? = nil,
            parentTaskId: Coder::Coder.Text<Int64>? = nil,
            pipelineTaskStatus: [Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetailPipelineTaskStatus]? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetail.State? = nil,
            taskId: Coder::Coder.Text<Int64>? = nil,
            taskName: String? = nil,
            taskUniqueName: String? = nil
        ) {
            self.createTime = createTime
            self.endTime = endTime
            self.error = error
            self.execution = execution
            self.executorDetail = executorDetail
            self.inputs = inputs
            self.outputs = outputs
            self.parentTaskId = parentTaskId
            self.pipelineTaskStatus = pipelineTaskStatus
            self.startTime = startTime
            self.state = state
            self.taskId = taskId
            self.taskName = taskName
            self.taskUniqueName = taskUniqueName
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetail.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "PENDING": .pending
            case "RUNNING": .running
            case "SUCCEEDED": .succeeded
            case "CANCEL_PENDING": .cancelPending
            case "CANCELLING": .cancelling
            case "CANCELLED": .cancelled
            case "FAILED": .failed
            case "SKIPPED": .skipped
            case "NOT_TRIGGERED": .notTriggered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .pending: "PENDING"
        case .running: "RUNNING"
        case .succeeded: "SUCCEEDED"
        case .cancelPending: "CANCEL_PENDING"
        case .cancelling: "CANCELLING"
        case .cancelled: "CANCELLED"
        case .failed: "FAILED"
        case .skipped: "SKIPPED"
        case .notTriggered: "NOT_TRIGGERED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetail {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case pending
        case running
        case succeeded
        case cancelPending
        case cancelling
        case cancelled
        case failed
        case skipped
        case notTriggered
        case other(String)
    }
}
