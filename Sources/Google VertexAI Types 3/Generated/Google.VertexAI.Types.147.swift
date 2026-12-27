public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Study: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("inactiveReason")
        public var inactiveReason: String?
        public var name: String?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1Study.State?
        @Named("studySpec")
        public var studySpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpec?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            inactiveReason: String? = nil,
            name: String? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1Study.State? = nil,
            studySpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpec? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.inactiveReason = inactiveReason
            self.name = name
            self.state = state
            self.studySpec = studySpec
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Study.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Study {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case inactive
        case completed
        case other(String)
    }
}
