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
    public struct GoogleCloudAiplatformV1Trial: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String?
        @Named("customJob")
        public var customJob: String?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("finalMeasurement")
        public var finalMeasurement: Google.VertexAI.GoogleCloudAiplatformV1Measurement?
        public var id: String?
        @Named("infeasibleReason")
        public var infeasibleReason: String?
        public var measurements: [Google.VertexAI.GoogleCloudAiplatformV1Measurement]?
        public var name: String?
        public var parameters: [Google.VertexAI.GoogleCloudAiplatformV1TrialParameter]?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1Trial.State?
        @Named("webAccessUris")
        public var webAccessUris: [String: String]?

        public init(
            clientId: String? = nil,
            customJob: String? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finalMeasurement: Google.VertexAI.GoogleCloudAiplatformV1Measurement? = nil,
            id: String? = nil,
            infeasibleReason: String? = nil,
            measurements: [Google.VertexAI.GoogleCloudAiplatformV1Measurement]? = nil,
            name: String? = nil,
            parameters: [Google.VertexAI.GoogleCloudAiplatformV1TrialParameter]? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1Trial.State? = nil,
            webAccessUris: [String: String]? = nil
        ) {
            self.clientId = clientId
            self.customJob = customJob
            self.endTime = endTime
            self.finalMeasurement = finalMeasurement
            self.id = id
            self.infeasibleReason = infeasibleReason
            self.measurements = measurements
            self.name = name
            self.parameters = parameters
            self.startTime = startTime
            self.state = state
            self.webAccessUris = webAccessUris
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Trial.State {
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

extension Google.VertexAI.GoogleCloudAiplatformV1Trial {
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
