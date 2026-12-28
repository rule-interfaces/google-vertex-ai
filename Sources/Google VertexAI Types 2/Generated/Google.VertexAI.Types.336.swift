public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PipelineTaskDetailPipelineTaskStatus: Hashable, Sendable, JSON.Coded {
        public var error: Google.VertexAI.GoogleRpcStatus?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetailPipelineTaskStatus.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetailPipelineTaskStatus.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.error = error
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetailPipelineTaskStatus.State {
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

extension Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetailPipelineTaskStatus {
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
