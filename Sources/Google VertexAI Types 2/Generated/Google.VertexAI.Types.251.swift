public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NasTrial: Hashable, Sendable, JSON.Coded {
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("finalMeasurement")
        public var finalMeasurement: Google.VertexAI.GoogleCloudAiplatformV1Measurement?
        public var id: String?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1NasTrial.State?

        public init(
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finalMeasurement: Google.VertexAI.GoogleCloudAiplatformV1Measurement? = nil,
            id: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1NasTrial.State? = nil
        ) {
            self.endTime = endTime
            self.finalMeasurement = finalMeasurement
            self.id = id
            self.startTime = startTime
            self.state = state
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NasTrial.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "REQUESTED": .requested
            case "ACTIVE": .active
            case "STOPPING": .stopping
            case "SUCCEEDED": .succeeded
            case "INFEASIBLE": .infeasible
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .requested: "REQUESTED"
        case .active: "ACTIVE"
        case .stopping: "STOPPING"
        case .succeeded: "SUCCEEDED"
        case .infeasible: "INFEASIBLE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NasTrial {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case requested
        case active
        case stopping
        case succeeded
        case infeasible
        case other(String)
    }
}
